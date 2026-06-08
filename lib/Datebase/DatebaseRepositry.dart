import 'dart:io';
import 'dart:typed_data';

// import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:mogapayment/Datebase/Datebase/datebase.dart';
import 'package:mogapayment/Datebase/Entity/Category.dart';
import 'package:mogapayment/Datebase/Entity/Parameter.dart';
import 'package:mogapayment/Datebase/Entity/Provider.dart';
import 'package:mogapayment/Datebase/Entity/Service.dart';
import 'package:mogapayment/Model/Response/ServicesResponse/ServicesListResponse.dart';
import 'package:mogapayment/Ui/Utils/UtilsFunctions.dart';
import 'package:mogapayment/Utils/AppUrl.dart';
import 'package:path/path.dart' as file_extension;
import 'package:image/image.dart' as img;
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

import 'DatabaseProvider.dart';

class DataBaseRepositry {
  // Enhanced database access with proper error handling and connection management
  static Future<AppDatabase> _getDatabase() async {
    try {
      if (!DatabaseProvider.isInitialized) {
        // print("Database not initialized, initializing now...");
      }
      return await DatabaseProvider.database;
    } catch (e) {
      // print("Database access error: $e");
      // Try to reinitialize database
      try {
        await DatabaseProvider.closeDatabase();
        return await DatabaseProvider.database;
      } catch (reinitError) {
        // // print("Database reinitialization failed: $reinitError");
        rethrow;
      }
    }
  }

  // Enhanced transaction wrapper with proper error handling
  static Future<T> _executeInTransaction<T>(
      Future<T> Function(AppDatabase) operation) async {
    try {
      final database = await _getDatabase();
      return await operation(database);
    } catch (e) {
      // // print("Transaction error: $e");
      rethrow;
    }
  }

  // Enhanced batch operation wrapper with proper error handling
  static Future<void> _executeBatchOperation(
      Future<void> Function(AppDatabase) operation) async {
    try {
      final database = await _getDatabase();
      await operation(database);
    } catch (e) {
      // // print("Batch operation error: $e");
      rethrow;
    }
  }

  // Enhanced data storage with proper error handling
  // static Future<bool> storeData(Data data, BuildContext context) async {
  //   try {
  //     if (data.item == null) {
  //       // print("Data item is null");
  //       return false;
  //     }
  //
  //     await _executeBatchOperation((database) async {
  //       if (data.item!.categories != null) {
  //         await storeCategories(data.item!.categories!);
  //       }
  //       if (data.item!.providers != null) {
  //         await storeProviders(data.item!.providers!);
  //       }
  //       if (data.item!.services != null) {
  //         await storeServices(data.item!.services!);
  //       }
  //       if (data.item!.parameters != null) {
  //         await storeParameters(data.item!.parameters!);
  //       }
  //     });
  //     return true;
  //   } catch (e) {
  //     // print("storeData error: $e");
  //     return false;
  //   }
  // }

  // Keep original method signature for backward compatibility
  // static storeDataOriginal(Data data, BuildContext context) async {
  //   try {
  //     await _executeBatchOperation((database) async {
  //       if (data.item?.categories != null) {
  //         await storeCategories(data.item!.categories!);
  //       }
  //       if (data.item?.providers != null) {
  //         await storeProviders(data.item!.providers!);
  //       }
  //       if (data.item?.services != null) {
  //         await storeServices(data.item!.services!);
  //       }
  //       if (data.item?.parameters != null) {
  //         await storeParameters(data.item!.parameters!);
  //       }
  //     });
  //   } catch (e) {
  //     // print("EX : $e");
  //   }
  // }

  static Future<bool> storePartialServiceData(Data data,
      BuildContext context) async {
    try {
      if (data.item == null) {
        // // print("Data item is null");
        return false;
      }

      await _executeBatchOperation((database) async {
        if (data.item!.services != null) {
          await storeServices(data.item!.services!);
        }
        if (data.item!.parameters != null) {
          await storeParameters(data.item!.parameters!);
        }
      });
      return true;
    } catch (e) {
      // // print("storePartialServiceData error: $e");
      return false;
    }
  }

  // Keep original method signature for backward compatibility
  static storePartialServiceDataOriginal(Data data,
      BuildContext context) async {
    try {
      await _executeBatchOperation((database) async {
        if (data.item?.services != null) {
          await storeServices(data.item!.services!);
        }
        if (data.item?.parameters != null) {
          await storeParameters(data.item!.parameters!);
        }
      });
    } catch (e) {
      // print("EXPartialData : $e");
    }
  }

  // static Future<bool> updateServiceAndProviderData(List<Providers> providers, List<Services> services) async {
  //   try {
  //     if (providers.isEmpty) {
  //       // print("Providers list is empty");
  //       return false;
  //     }
  //
  //     await _executeBatchOperation((database) async {
  //       await updateProviderIcon(providers);
  //     });
  //     return true;
  //   } catch (e) {
  //     // print("updateServiceAndProviderData error: $e");
  //     return false;
  //   }
  // }
  // ✅ دالة رئيسية تشغّل الاتنين مع بعض (providers + services)
  // static Future<bool> updateServiceAndProviderData(
  //     List<Providers> providers,) async {
  //   try {
  //     if (providers.isEmpty) {
  //       // print("Both providers and services lists are empty");
  //       return false;
  //     }
  //
  //     // 🔥 تنفيذ متوازي وآمن
  //     final results = await Future.wait<bool>([
  //       _safeExecute(() => updateProviderIcon(providers)),
  //       // _safeExecute(() => updateServiceIcon(services)),
  //     ]);
  //
  //     // ✅ لو واحدة منهم نجحت نرجّع true
  //     return results.any((result) => result == true);
  //   } catch (e) {
  //     // print("updateServiceAndProviderData error: $e");
  //     return false;
  //   }
  // }
  //
  // // ✅ دالة آمنة لعزل الأخطاء داخل Future.wait
  // static Future<bool> _safeExecute(Future<bool> Function() task) async {
  //   try {
  //     return await task();
  //   } catch (e) {
  //     // print("Safe execute error: $e");
  //     return false;
  //   }
  // }

  ///////////////// insert //////////////////////////

  // static Future<bool> storeCategories(List<Categories> categories) async {
  //   try {
  //     if (categories.isEmpty) {
  //       // print("Categories list is empty");
  //       return false;
  //     }
  //
  //     return await _executeInTransaction<bool>((database) async {
  //       final categoriesDao = database.categoryDao;
  //       List<Category> list = [];
  //
  //       for (final item in categories) {
  //         try {
  //           if (item.id == null || item.nameAr == null || item.icon == null) {
  //             // print("Skipping category with null values: ${item.id}");
  //             continue;
  //           }
  //
  //           String icon;
  //           final ext = file_extension.extension(item.icon!);
  //           final fileName = '${item.nameAr!}$ext';
  //           final url = "https://${AppUrl.AppDomain}${item.icon}";
  //
  //           final file = await downloadAndCompressImage(url, fileName);
  //           final iconPath = file?.path ?? "";
  //
  //           final category = Category(
  //             item.id!,
  //             item.nameAr!,
  //             item.descriptionAr ?? "",
  //             iconPath,
  //             item.sort ?? 0,
  //           );
  //
  //           list.add(category);
  //           await categoriesDao.insertCategory(category);
  //         } catch (e) {
  //           // print("Error processing category ${item.id}: $e");
  //           continue;
  //         }
  //       }
  //
  //       return list.isNotEmpty;
  //     });
  //   } catch (e) {
  //     // print("storeCategories error: $e");
  //     return false;
  //   }
  // }
  //
  // // Keep original method signature for backward compatibility
  // static storeCategoriesOriginal(List<Categories> categories) async {
  //   await _executeBatchOperation((database) async {
  //     final categoriesDao = database.categoryDao;
  //     List<Category> list = [];
  //     Category category;
  //     for (int i = 0; i < categories.length; i++) {
  //       try {
  //         Categories item = categories.elementAt(i);
  //         String icon;
  //         final ext = file_extension.extension(item.icon ?? '');
  //         final fileName = '${item.nameAr}$ext';
  //         final url = "https://${AppUrl.AppDomain}${item.icon}";
  //         final file = await downloadAndCompressImage(url, fileName);
  //         final iconPath = file?.path ?? "";
  //         category = Category(
  //             item.id!, item.nameAr!, item.descriptionAr!, iconPath,
  //             item.sort!);
  //
  //         list.add(category);
  //         await categoriesDao.insertCategory(category);
  //       } catch (e) {
  //         // print("Error processing category: $e");
  //         continue;
  //       }
  //     }
  //   });
  // }

  static Future<bool> storeProviders(List<Providers> providers) async {
    try {
      if (providers.isEmpty) {
        // print("Providers list is empty");
        return false;
      }

      return await _executeInTransaction<bool>((database) async {
        final providersDao = database.providerDao;
        List<Provider> list = [];

        for (final item in providers) {
          try {
            if (item.id == null || item.nameAr == null) {
              // print("Skipping provider with null values: ${item.id}");
              continue;
            }

            final provider = Provider(
              item.id!,
              item.nameAr!,
              item.descriptionAr ?? "",
              item.icon ?? "",
              item.sort ?? 0,
              item.categoryId ?? 0,
            );

            list.add(provider);
            await providersDao.insertProvider(provider);
          } catch (e) {
            // print("Error processing provider ${item.id}: $e");
            continue;
          }
        }

        return list.isNotEmpty;
      });
    } catch (e) {
      // print("storeProviders error: $e");
      return false;
    }
  }

  // Keep original method signature for backward compatibility
  static storeProvidersOriginal(List<Providers> providers) async {
    await _executeBatchOperation((database) async {
      final providersDao = database.providerDao;
      List<Provider> list = [];
      for (int i = 0; i < providers.length; i++) {
        try {
          Providers item = providers.elementAt(i);
          Provider provider = Provider(
              item.id ?? 0,
              item.nameAr ?? "",
              item.descriptionAr ?? "",
              item.icon ?? "",
              item.sort ?? 0,
              item.categoryId ?? 0);
          list.add(provider);
          await providersDao.insertProvider(provider);
        } catch (e) {
          // print(e.toString());
        }
      }
    });
  }

  static Future<bool> storeServices(List<Services> services) async {
    try {
      if (services.isEmpty) {
        // print("Services list is empty");
        return false;
      }

      return await _executeInTransaction<bool>((database) async {
        final servicesDao = database.serviceDao;
        List<Service> list = [];

        for (final item in services) {
          try {
            if (item.id == null || item.nameAr == null ||
                item.serviceConfig == null) {
              // print("Skipping service with null values: ${item.id}");
              continue;
            }

            final service = Service(
              item.id!,
              item.nameAr!,
              item.icon ?? "",
              item.sort ?? 0,
              item.providerId ?? 0,
              item.currentServiceProviderId ?? 0,
              item.serviceConfig!.descriptionAr ?? "",
              item.serviceConfig!.poweredByAr ?? "",
              item.serviceConfig!.priceValue ?? 0.0,
              item.serviceConfig!.priceMinValue ?? 0.0,
              item.serviceConfig!.priceMaxValue ?? 0.0,
              item.serviceConfig!.paymentType ?? 0,
              item.isFav ?? false,
              item.serviceConfig!.ExceptionCase ?? 0,
              item.serviceVersion ?? 0,
              item.fawryCode ?? "",
              item.fieldsAutoUpdateEnabled ?? false,
              item.isMainService ?? false,
              item.isAllowedService ?? false,
              item.isNFCService ?? false,
            );

            list.add(service);
            await servicesDao.insertService(service);
          } catch (e) {
            // print("Error processing service ${item.id}: $e");
            continue;
          }
        }

        return list.isNotEmpty;
      });
    } catch (e) {
      // print("storeServices error: $e");
      return false;
    }
  }

  // Keep original method signature for backward compatibility
  static storeServicesOriginal(List<Services> services) async {
    await _executeBatchOperation((database) async {
      final servicesDao = database.serviceDao;
      List<Service> list = [];
      for (int i = 0; i < services.length; i++) {
        try {
          Services item = services.elementAt(i);
          Service service = Service(
            item.id ?? 0,
            item.nameAr ?? "",
            item.icon ?? "",
            item.sort ?? 0,
            item.providerId ?? 0,
            item.currentServiceProviderId ?? 0,
            item.serviceConfig!.descriptionAr ?? "",
            item.serviceConfig!.poweredByAr ?? "",
            item.serviceConfig!.priceValue ?? 0,
            item.serviceConfig!.priceMinValue ?? 0,
            item.serviceConfig!.priceMaxValue ?? 0,
            item.serviceConfig!.paymentType ?? 0,
            item.isFav ?? false,
            item.serviceConfig!.ExceptionCase ?? 0,
            item.serviceVersion ?? 0,
            item.fawryCode ?? "",
            item.fieldsAutoUpdateEnabled ?? false,
            item.isMainService ?? false,
            item.isAllowedService ?? false,
            item.isNFCService ?? false,
          );

          list.add(service);
          await servicesDao.insertService(service);
        } catch (e) {
          // print("storeServices: ${e.toString()}");
        }
      }
    });
  }

  static Future<bool> storeParameters(List<Parameters> parameters) async {
    try {
      if (parameters.isEmpty) {
        // print("Parameters list is empty");
        return false;
      }

      return await _executeInTransaction<bool>((database) async {
        final parametersDao = database.parameterDao;
        List<Parameter> list = [];

        for (final item in parameters) {
          try {
            if (item.id == null || item.nameAr == null) {
              // print("Skipping parameter with null values: ${item.id}");
              continue;
            }

            final parameter = Parameter(
              item.id!,
              item.nameAr!,
              item.minLength ?? 0,
              item.maxLength ?? 0,
              item.controleType ?? 0,
              item.serviceId ?? 0,
              item.key ?? "",
            );

            list.add(parameter);
            await parametersDao.insertParameter(parameter);
          } catch (e) {
            // print("Error processing parameter ${item.id}: $e");
            continue;
          }
        }

        if (list.isNotEmpty) {
          UtilsFunctions.createToast("Done");
        }

        return list.isNotEmpty;
      });
    } catch (e) {
      // print("storeParameters error: $e");
      return false;
    }
  }

  // Keep original method signature for backward compatibility
  static storeParametersOriginal(List<Parameters> parameters) async {
    await _executeBatchOperation((database) async {
      final parametersDao = database.parameterDao;
      List<Parameter> list = [];
      for (int i = 0; i < parameters.length; i++) {
        try {
          Parameters item = parameters.elementAt(i);
          Parameter parameter = Parameter(
              item.id ?? 0,
              item.nameAr ?? "",
              item.minLength ?? 0,
              item.maxLength ?? 0,
              item.controleType ?? 0,
              item.serviceId ?? 0,
              item.key ?? "");
          try {
            list.add(parameter);
          } catch (ex) {
            // print("ParametersEx: ${ex.toString()}");
            continue;
          }
          try {
            await parametersDao.insertParameter(parameter);
          } catch (ex) {
            // print("ParametersEx1: ${ex.toString()}");
            continue;
          }
        } catch (e) {
          // // print("ParametersEx2: ${e.toString()}");
        }
      }
      UtilsFunctions.createToast("Done");
    });
  }

  ///////////////////////////////////////

  ///// Store Partial Data

  static Future<bool> storePartialData(Data data, BuildContext context) async {
    try {
      if (data.item == null) {
        // print("Data item is null");
        return false;
      }

      bool isCat = false,
          isPro = false,
          isSer = false,
          isPara = false;

      await _executeBatchOperation((database) async {
        if (data.item!.categories != null) {
          isCat = await storePartialCategories(data.item!.categories!);
        }
        if (data.item!.providers != null) {
          isPro = await storeOneProvider(data.item!.providers!);
        }
        if (data.item!.services != null) {
          isSer = await storeOneService(data.item!.services!);
        }
        if (data.item!.parameters != null) {
          isPara = await storeNewParameter(data.item!.parameters!);
        }
      });

      return isCat && isPro && isSer && isPara;
    } catch (e) {
      // print("storePartialData error: $e");
      return false;
    }
  }

  static Future<bool> storeUnsavedData(Data data, BuildContext context) async {
    try {
      if (data.item == null) {
        // print("Data item is null");
        return false;
      }

      await _executeBatchOperation((database) async {
        if (data.item!.providers != null) {
          await storeOneProvider(data.item!.providers!);
        }
        if (data.item!.services != null) {
          await storeOneService(data.item!.services!);
        }
        if (data.item!.parameters != null) {
          await storeNewParameter(data.item!.parameters!);
        }
      });
      return true;
    } catch (e) {
      // print("storeUnsavedData error: $e");
      return false;
    }
  }

  static Future<bool> storePartialCategories(
      List<Categories> categories) async {
    try {
      if (categories.isEmpty) {
        // print("Categories list is empty");
        return false;
      }

      return await _executeInTransaction<bool>((database) async {
        final categoriesDao = database.categoryDao;
        bool anySaved = false;
        final toInsert = <Category>[];

        for (final item in categories) {
          try {
            if (item.id == null || item.nameAr == null) {
              //print("Skipping category with null values: ${item.id}");
              continue;
            }

            final existing = await categoriesDao.getCategory(
                item.id.toString());

            if (existing == null) {
              final extension = file_extension.extension(item.icon ?? "");
              final iconName = "${item.nameAr ?? "icon"}$extension";

              // final file = await saveImage(
              //   "https://${AppUrl.AppDomain}${item.icon}",
              //   iconName,
              // );

              final category = Category(
                item.id!,
                item.nameAr!,
                item.descriptionAr ?? "",
                item.icon ?? "",
                item.sort ?? 0,
              );

              toInsert.add(category);
              anySaved = true;
            } else {
              //print("⏩ Category already exists: ${existing.id}");
            }
          } catch (e) {
            //print("⚠️ Failed to prepare category ${item.id}: $e");
          }
        }

        if (toInsert.isNotEmpty) {
          await categoriesDao.insertCategories(toInsert);
          //print("✅ Inserted ${toInsert.length} categories in one transaction");
        }

        return anySaved;
      });
    } catch (e) {
      //print("storePartialCategories error: $e");
      return false;
    }
  }

  ///// Store Category
  static Future<bool> storeOneCategory(List<Categories> categories) async {
    try {
      if (categories.isEmpty) {
        //print("Categories list is empty");
        return false;
      }

      return await _executeInTransaction<bool>((database) async {
        bool isSaved = false;
        final categoriesDao = database.categoryDao;

        for (final item in categories) {
          try {
            if (item.id == null || item.nameAr == null || item.icon == null) {
              //print("Skipping category with null values: ${item.id}");
              continue;
            }

            //print("New Category Id: ${item.id}");
            Category? response = await isCategoryExist(item.id.toString());

            if (response == null) {
              final extension = file_extension.extension(item.icon!);
              String iconName = "${item.nameAr!}$extension";
              String icon;

              // final file = await saveImage(
              //   "https://${AppUrl.AppDomain}${item.icon}",
              //   iconName,
              // );

              // if (file != null) {
              //   icon = file.path;
              // } else {
                icon = item.icon!;


              final category = Category(
                item.id!,
                item.nameAr!,
                item.descriptionAr ?? "",
                icon,
                item.sort ?? 0,
              );

              await categoriesDao.insertCategory(category);
              isSaved = true;
            } else {
              //print("No Category Stored: ${response.id}");
              isSaved = false;
            }
          } catch (e) {
            //print("storeOneCategory error: ${e.toString()}");
            isSaved = false;
          }
        }
        return isSaved;
      });
    } catch (e) {
      //print("storeOneCategory error: $e");
      return false;
    }
  }

  ///// Store Provider
  static Future<bool> storeOneProvider(List<Providers> providers) async {
    try {
      if (providers.isEmpty) {
        //print("Providers list is empty");
        return false;
      }

      return await _executeInTransaction<bool>((database) async {
        bool isSaved = false;
        final providersDao = database.providerDao;

        for (final item in providers) {
          try {
            if (item.id == null || item.nameAr == null) {
              //print("Skipping provider with null values: ${item.id}");
              continue;
            }

            Provider? response = await isProviderExist(item.id.toString());

            if (response == null) {
              final extension = file_extension.extension(item.icon ?? "");
              String iconName = "${item.nameAr!}$extension";
              String icon;

              // final file = await saveImage(
              //   "https://${AppUrl.AppDomain}${item.icon}",
              //   iconName,
              // );

              // if (file != null) {
              //   icon = file.path;
              // } else {
                icon = item.icon ?? "";
              // }

              final provider = Provider(
                item.id!,
                item.nameAr!,
                item.descriptionAr ?? "",
                icon,
                item.sort ?? 0,
                item.categoryId ?? 0,
              );

              await providersDao.insertProvider(provider);
              isSaved = true;
            } else {
              //print("No Provider Stored: ${response.id}");
              isSaved = false;
            }
          } catch (e) {
            //print("storeOneProviderEx: ${e.toString()}");
            isSaved = false;
          }
        }
        return isSaved;
      });
    } catch (e) {
      //print("storeOneProvider error: $e");
      return false;
    }
  }

  ///// update one service
  static Future<bool> storeOneService(List<Services> services) async {
    try {
      if (services.isEmpty) {
        //print("Services list is empty");
        return false;
      }

      return await _executeInTransaction<bool>((database) async {
        bool isSaved = false;
        final servicesDao = database.serviceDao;

        for (final item in services) {
          try {
            if (item.id == null || item.nameAr == null ||
                item.serviceConfig == null) {
              //print("Skipping service with null values: ${item.id}");
              continue;
            }

            Service? service = await servicesDao.isFavService(
                item.id.toString());

            if (service == null) {
              final newService = Service(
                item.id!,
                item.nameAr!,
                item.icon ?? "",
                item.sort ?? 0,
                item.providerId ?? 0,
                item.currentServiceProviderId ?? 0,
                item.serviceConfig!.descriptionAr ?? "",
                item.serviceConfig!.poweredByAr ?? "",
                item.serviceConfig!.priceValue ?? 0.0,
                item.serviceConfig!.priceMinValue ?? 0.0,
                item.serviceConfig!.priceMaxValue ?? 0.0,
                item.serviceConfig!.paymentType ?? 0,
                item.isFav ?? false,
                item.serviceConfig!.ExceptionCase ?? 0,
                item.serviceVersion ?? 0,
                item.fawryCode ?? "",
                item.fieldsAutoUpdateEnabled ?? false,
                item.isMainService ?? false,
                item.isAllowedService ?? false,
                item.isNFCService ?? false,
              );

              try {
                await servicesDao.insertService(newService);
                isSaved = true;
              } catch (ex) {
                //print("storeServicesEx1: ${ex.toString()}");
                isSaved = false;
              }
            } else {
              //print("No Service Stored: ${service.id}");
            }
          } catch (e) {
            //print("storeOneService error: $e");
            isSaved = false;
          }
        }
        return isSaved;
      });
    } catch (e) {
      //print("storeOneService error: $e");
      return false;
    }
  }

  static Future<bool> storeNewParameter(List<Parameters> parameters) async {
    try {
      if (parameters.isEmpty) {
        //print("Parameters list is empty");
        return false;
      }

      return await _executeInTransaction<bool>((database) async {
        bool isSaved = false;
        final parametersDao = database.parameterDao;

        for (final item in parameters) {
          try {
            if (item.id == null || item.nameAr == null) {
              //print("Skipping parameter with null values: ${item.id}");
              continue;
            }

            Parameter? parameter = await isParameterExist(item.id.toString());

            if (parameter == null) {
              final newParameter = Parameter(
                item.id!,
                item.nameAr!,
                item.minLength ?? 0,
                item.maxLength ?? 0,
                item.controleType ?? 0,
                item.serviceId ?? 0,
                item.key ?? "",
              );

              try {
                await parametersDao.insertParameter(newParameter);
                isSaved = true;
              } catch (ex) {
                //print("ParametersEx1: ${ex.toString()}");
                isSaved = false;
              }
            }
          } catch (e) {
            //print("ParametersEx2: ${e.toString()}");
            isSaved = false;
          }
        }

        if (isSaved) {
          UtilsFunctions.createToast("Done");
        }

        return isSaved;
      });
    } catch (e) {
      print("storeNewParameter error: $e");
      return false;
    }
  }

  static Future<Category?> isCategoryExist(String categoryId) async {
    try {
      if (categoryId.isEmpty) {
        print("Category ID is empty");
        return null;
      }

      final database = await _getDatabase();
      final categoryDao = database.categoryDao;
      Category? category = await categoryDao.getCategory(categoryId);
      return category;
    } catch (e) {
      print("Error checking category existence: $e");
      return null;
    }
  }

  static Future<Provider?> isProviderExist(String providerId) async {
    try {
      if (providerId.isEmpty) {
        print("Provider ID is empty");
        return null;
      }

      final database = await _getDatabase();
      final providerDao = database.providerDao;
      Provider? provider = await providerDao.getProvider(providerId);
      return provider;
    } catch (e) {
      print("Error checking provider existence: $e");
      return null;
    }
  }

  static Future<Parameter?> isParameterExist(String parameterId) async {
    try {
      if (parameterId.isEmpty) {
        print("Parameter ID is empty");
        return null;
      }

      final database = await _getDatabase();
      final parameterDao = database.parameterDao;
      Parameter? parameter = await parameterDao.getParameter(parameterId);
      return parameter;
    } catch (e) {
      print("Error checking parameter existence: $e");
      return null;
    }
  }

  ////////////// update service and provider icons ////////////
// ✅ دالة تحديث أيقونات المزودين
  static Future<bool> updateProviderIcon(List<Providers> providers) async {
    try {
      if (providers.isEmpty) {
        print("Providers list is empty");
        return false;
      }

      return await _executeInTransaction<bool>((database) async {
        final providersDao = database.providerDao;
        final servicesDao = database.serviceDao;
        int updatedCount = 0;

        for (final item in providers) {
          try {
            if (item.id == null || item.nameAr == null || item.icon == null) {
              print("Skipping provider with null values: ${item.id}");
              continue;
            }

            final ext = file_extension.extension(item.icon!);
            final fileName = '${item.nameAr}$ext';
            final url = "https://${AppUrl.AppDomain}${item.icon}";

            // final file = await saveImage(url, fileName);
            final iconPath = item.icon??"";

            await providersDao.updateProviderIcon(iconPath, "${item.id}");
            await servicesDao.updateServiceIcon(iconPath, "${item.id}");
            updatedCount++;
          } catch (e) {
            print('Error updating provider icon for ${item.id}: $e');
            continue;
          }
        }

        return updatedCount > 0;
      });
    } catch (e) {
      print("updateProviderIcon error: $e");
      return false;
    }
  }

  //  static Future<bool> retrySaveProviderIconById({
  //   required String providerId,
  //   required String providerName,
  //   required String iconUrl,
  // }) async {
  //   try {
  //     if (providerId.isEmpty || iconUrl.isEmpty || !iconUrl.startsWith('http')) {
  //       return false;
  //     }
  //
  //     return await _executeInTransaction<bool>((database) async {
  //       final providersDao = database.providerDao;
  //       final servicesDao = database.serviceDao;
  //
  //       // ✅ اسم ملف نظيف
  //       final safeName =
  //       providerName.replaceAll(RegExp(r'[^\w\.\-]'), '_');
  //
  //       final ext = file_extension.extension(iconUrl).isNotEmpty
  //           ? file_extension.extension(iconUrl)
  //           : '.png';
  //
  //       final fileName = '$providerName$ext';
  //
  //       final file = await saveImage(iconUrl, fileName);
  //
  //       // ✅ اتحفظ بنجاح
  //       if (file != null && await file.exists()) {
  //         await providersDao.updateProviderIcon(
  //           file.path,
  //           providerId,
  //         );
  //
  //         await servicesDao.updateServiceIcon(
  //           file.path,
  //           providerId,
  //         );
  //
  //         return true;
  //       }
  //
  //       return false;
  //     });
  //   } catch (e) {
  //     print("retrySaveProviderIconById error: $e");
  //     return false;
  //   }
  // }

  // ✅ دالة تحديث أيقونات الخدمات
  // static Future<bool> updateServiceIcon(List<Services> services) async {
  //   try {
  //     if (services.isEmpty) {
  //       print("Services list is empty");
  //       return false;
  //     }
  //
  //     return await _executeInTransaction<bool>((database) async {
  //       final servicesDao = database.serviceDao;
  //       int updatedCount = 0;
  //
  //       for (final item in services) {
  //         try {
  //           if (item.id == null || item.nameAr == null || item.icon == null) {
  //             print("Skipping service with null values: ${item.id}");
  //             continue;
  //           }
  //
  //           final extension = file_extension.extension(item.icon!);
  //           final iconName = "${item.nameAr!}$extension";
  //
  //           final file = await saveImage(
  //             "https://${AppUrl.AppDomain}${item.icon}",
  //             iconName,
  //           );
  //
  //           final iconPath = file?.path ?? "";
  //
  //           await servicesDao.updateServiceIcon(iconPath, "${item.id}");
  //           updatedCount++;
  //         } catch (e) {
  //           print("Error updating service icon for ${item.id}: $e");
  //           continue;
  //         }
  //       }
  //
  //       return updatedCount > 0;
  //     });
  //   } catch (e) {
  //     print("updateServiceIcon error: $e");
  //     return false;
  //   }
  // }


  // static Future<File?> saveAndResizeImage(String url, String name) async {
  //   try {
  //     final response = await Dio().get<List<int>>(
  //       url,
  //       options: Options(
  //         responseType: ResponseType.bytes,
  //         receiveTimeout: const Duration(seconds: 30),
  //         sendTimeout: const Duration(seconds: 30),
  //       ),
  //     );
  //
  //     if (response.statusCode != 200 || response.data == null) {
  //       print("Failed to download image: ${response.statusCode}");
  //       return null;
  //     }
  //
  //     final imageBytes = response.data!;
  //     final img.Image? originalImage = img.decodeImage(imageBytes);
  //
  //     if (originalImage == null) {
  //       print("Failed to decode image");
  //       return null;
  //     }
  //
  //     final resizedImage = img.copyResize(originalImage, width: 100);
  //     final directory = await getApplicationDocumentsDirectory();
  //     final filePath = '${directory.path}/$name';
  //     final file = File(filePath)
  //       ..writeAsBytesSync(img.encodeJpg(resizedImage, quality: 70));
  //
  //     return file;
  //   } catch (e) {
  //     print("Image resize error: $e");
  //     return null;
  //   }
  // }

  // static Future<File?> downloadAndCompressImage(String url,
  //     String fileName) async {
  //   try {
  //     final dio = Dio();
  //     final response = await dio.get<List<int>>(
  //       url,
  //       options: Options(
  //         responseType: ResponseType.bytes,
  //         receiveTimeout: const Duration(seconds: 30),
  //         sendTimeout: const Duration(seconds: 30),
  //       ),
  //     );
  //
  //     if (response.statusCode == 200 && response.data != null) {
  //       final image = img.decodeImage(response.data!);
  //       if (image == null) {
  //         print("Failed to decode image");
  //         return null;
  //       }
  //
  //       final compressed = img.encodeJpg(image, quality: 70);
  //       final dir = await getApplicationDocumentsDirectory();
  //       final filePath = file_extension.join(dir.path, fileName);
  //
  //       final file = File(filePath);
  //       await file.writeAsBytes(compressed);
  //       return file;
  //     } else {
  //       print("Failed to download image: ${response.statusCode}");
  //     }
  //   } catch (e) {
  //     print("Error downloading/compressing: $e");
  //   }
  //   return null;
  // }

  ///////////////////////////////////////
  static bool isNumeric(String? s) {
    if (s == null || s.isEmpty) {
      return false;
    }
    return double.tryParse(s) != null;
  }

  /////////////// get All Services//////////////
  static Future<List<Service>> getAllServices(dynamic id) async {
    try {
      final database = await _getDatabase();
      final servicesDao = database.serviceDao;
      List<Service> list = await servicesDao.getAllServices();
      List<Service> searchedList = [];

      if (id == null || id
          .toString()
          .isEmpty) {
        searchedList.addAll(list);
      } else {
        final searchId = id.toString();
        if (isNumeric(searchId)) {
          for (var element in list) {
            if (element.FawryCode.contains(searchId)) {
              searchedList.add(element);
            } else if (element.id.toString() == searchId) {
              searchedList.add(element);
            }
          }
        } else {
          for (var element in list) {
            if (element.nameAr.contains(searchId)) {
              searchedList.add(element);
            }
          }
        }
      }

      return searchedList;
    } catch (e) {
      print("Error getting all services: $e");
      return [];
    }
  }

  ///////////////////////// retrieve ////////////////////////

  static Future<List<Category>> getCategories() async {
    try {
      final database = await _getDatabase();
      final categoriesDao = database.categoryDao;
      List<Category> list = await categoriesDao.getCategories();
      return list;
    } catch (e) {
      print("Error getting categories: $e");
      return [];
    }
  }

  static Future<List<Provider>> getAllProviders() async {
    try {
      final database = await _getDatabase();
      final providersDao = database.providerDao;
      List<Provider> list = await providersDao.getAllProviders();
      return list;
    } catch (e) {
      print("Error getting all providers: $e");
      return [];
    }
  }


  static Future<String> getProvider(id) async {
    try {
      final database = await _getDatabase();
      final providersDao = database.providerDao;
      Provider? list = await providersDao.getProvider(id);
      return list!.icon;
    } catch (e) {
      print("Error getting all providers: $e");
      return "";
    }
  }

  static Future<List<Provider>> getProviders(String categoryID) async {
    try {
      if (categoryID.isEmpty) {
        print("Category ID is empty");
        return [];
      }

      final database = await _getDatabase();
      final providersDao = database.providerDao;
      List<Provider> list = await providersDao.getProviders(categoryID);
      return list;
    } catch (e) {
      print("Error getting providers: $e");
      return [];
    }
  }

  static Future<List<Service>> getServices(String providerID) async {
    try {
      if (providerID.isEmpty) {
        print("Provider ID is empty");
        return [];
      }

      final database = await _getDatabase();
      final servicesDao = database.serviceDao;
      List<Service> list = await servicesDao.getServices(providerID);
      return list;
    } catch (e) {
      print("Error getting services: $e");
      return [];
    }
  }

  static Future<List<Parameter>> getParameters(String serviceID) async {
    try {
      if (serviceID.isEmpty) {
        print("Service ID is empty");
        return [];
      }

      final database = await _getDatabase();
      final parametersDao = database.parameterDao;
      List<Parameter> list = await parametersDao.getParameters(serviceID);
      return list;
    } catch (e) {
      print("Error getting parameters: $e");
      return [];
    }
  }

  ///////////////////////// delete ////////////////////////

  static Future<bool> removeCategoriesFromDateBase() async {
    try {
      return await _executeInTransaction<bool>((database) async {
        final categoryDao = database.categoryDao;
        await categoryDao.deleteAllCategories();
        List<Category> list = await categoryDao.getCategories();
        return list.isEmpty;
      });
    } catch (e) {
      print("Error removing categories: $e");
      return false;
    }
  }

  static Future<bool> removeProvidersFromDateBase() async {
    try {
      return await _executeInTransaction<bool>((database) async {
        final providerDao = database.providerDao;
        await providerDao.deleteAllProviders();
        List<Provider> list = await providerDao.getAllProviders();
        return list.isEmpty;
      });
    } catch (e) {
      print("Error removing providers: $e");
      return false;
    }
  }

  static Future<bool> removeServicesFromDateBase() async {
    try {
      return await _executeInTransaction<bool>((database) async {
        final servicesDao = database.serviceDao;
        await servicesDao.deleteAllServices();
        List<Service> list = await servicesDao.getAllServices();
        return list.isEmpty;
      });
    } catch (e) {
      print("Error removing services: $e");
      return false;
    }
  }

  static Future<bool> removeOneServiceFromDateBase(String serviceID) async {
    try {
      if (serviceID.isEmpty) {
        print("Service ID is empty");
        return false;
      }

      return await _executeInTransaction<bool>((database) async {
        final servicesDao = database.serviceDao;
        try {
          await servicesDao.deleteOneService(serviceID);
        } catch (e) {
          print("Error deleting service: $e");
        }
        Service? service = await servicesDao.isFavService(serviceID);
        return service == null;
      });
    } catch (e) {
      print("Error removing one service: $e");
      return false;
    }
  }

  static Future<bool> removeCategoriesIfExistFromDateBase(
      String categoryId) async {
    try {
      if (categoryId.isEmpty) {
        print("Category ID is empty");
        return false;
      }

      return await _executeInTransaction<bool>((database) async {
        final categoryDao = database.categoryDao;
        try {
          await categoryDao.deleteCategoriesIfExist(categoryId);
        } catch (e) {
          print("Error deleting category: $e");
        }
        Category? category = await categoryDao.getCategory(categoryId);
        return category == null;
      });
    } catch (e) {
      print("Error removing categories if exist: $e");
      return false;
    }
  }

  static Future<bool> removeProvidersIfExistFromDateBase(
      String providerID) async {
    try {
      if (providerID.isEmpty) {
        print("Provider ID is empty");
        return false;
      }

      return await _executeInTransaction<bool>((database) async {
        final providerDao = database.providerDao;
        try {
          await providerDao.deleteProvidersIfExist(providerID);
        } catch (e) {
          print("Error deleting provider: $e");
        }
        Provider? provider = await providerDao.getProvider(providerID);
        return provider == null;
      });
    } catch (e) {
      print("Error removing providers if exist: $e");
      return false;
    }
  }

  static Future<bool> removeParametersFromDateBase() async {
    try {
      return await _executeInTransaction<bool>((database) async {
        final parameterDao = database.parameterDao;
        await parameterDao.deleteAllParameters();
        List<Parameter> list = await parameterDao.getAllParameters();
        return list.isEmpty;
      });
    } catch (e) {
      print("Error removing parameters: $e");
      return false;
    }
  }

  static Future<bool> removeParametersForOneServiceFromDateBase(
      String serviceID) async {
    try {
      if (serviceID.isEmpty) {
        print("Service ID is empty");
        return false;
      }

      return await _executeInTransaction<bool>((database) async {
        final parameterDao = database.parameterDao;
        try {
          await parameterDao.deleteParametersForOneService(serviceID);
        } catch (e) {
          print("Error deleting parameters for service: $e");
        }
        List<Parameter> list = await parameterDao.getParameters(serviceID);
        return list.isEmpty;
      });
    } catch (e) {
      print("Error removing parameters for one service: $e");
      return false;
    }
  }

  //////////////////////// favourite //////////////////////

  static Future<Service?> isFav(String serviceID) async {
    try {
      if (serviceID.isEmpty) {
        print("Service ID is empty");
        return null;
      }

      final database = await _getDatabase();
      final servicesDao = database.serviceDao;
      Service? service = await servicesDao.isFavService(serviceID);
      return service;
    } catch (e) {
      print("Error checking favorite service: $e");
      return null;
    }
  }

  static Future<bool> updateFavService(bool isFav, String serviceID) async {
    try {
      if (serviceID.isEmpty) {
        print("Service ID is empty");
        return false;
      }

      await _executeInTransaction<void>((database) async {
        final servicesDao = database.serviceDao;
        await servicesDao.updateServices(isFav, serviceID);
      });
      return true;
    } catch (e) {
      print("Error updating favorite service: $e");
      return false;
    }
  }

  // Keep original method signature for backward compatibility
  static updateFavServiceOriginal(bool isFav, String serviceID) async {
    try {
      await _executeInTransaction<void>((database) async {
        final servicesDao = database.serviceDao;
        await servicesDao.updateServices(isFav, serviceID);
      });
    } catch (e) {
      print("Error updating favorite service: $e");
    }
  }

  static Future<List<Service>> getFavServices() async {
    try {
      final database = await _getDatabase();
      final servicesDao = database.serviceDao;
      List<Service> list = await servicesDao.getFavServices();
      return list;
    } catch (e) {
      print("Error getting favorite services: $e");
      return [];
    }
  }



  //////// download image to local
  // static Future<File?> saveImage(String url, String imageName) async {
  //   try {
  //     if (url.isEmpty || imageName.isEmpty) {
  //       print("URL or image name is empty");
  //       return null;
  //     }
  //
  //     final appStorage = await getApplicationDocumentsDirectory();
  //     final File file = File('${appStorage.path}/$imageName');
  //
  //     final response = await Dio().get(
  //       url,
  //       options: Options(
  //         responseType: ResponseType.bytes,
  //         followRedirects: false,
  //         receiveTimeout: const Duration(seconds: 30),
  //         sendTimeout: const Duration(seconds: 30),
  //       ),
  //     );
  //
  //     if (response.statusCode != 200 || response.data == null) {
  //       print("Failed to download image: ${response.statusCode}");
  //       return null;
  //     }
  //
  //     final raf = file.openSync(mode: FileMode.write);
  //     raf.writeFromSync(response.data);
  //     await raf.close();
  //
  //     return file;
  //   } catch (e) {
  //     print("Save Image Error: ${e.toString()}");
  //     return null;
  //   }
  // }
}

  // static Future<String> createFolder(String cow) async {
  //   try {
  //     if (cow.isEmpty) {
  //       print("Folder name is empty");
  //       return "";
  //     }
  //
  //     final dir = Directory(
  //       (Platform.isAndroid
  //               ? await getExternalStorageDirectory() //FOR ANDROID
  //               : await getApplicationSupportDirectory() //FOR IOS
  //           )!
  //               .path +
  //           '/$cow',
  //     );
  //
  //     var status = await Permission.storage.status;
  //     if (!status.isGranted) {
  //       await Permission.storage.request();
  //     }
  //
  //     if ((await dir.exists())) {
  //       return dir.path;
  //     } else {
  //       await dir.create(recursive: true);
  //       return dir.path;
  //     }
  //   } catch (e) {
  //     print("Error creating folder: $e");
  //     return "";
  //   }
  // }

  // Enhanced cleanup method
  // static Future<void> cleanup() async {
  //   try {
  //     // Close any open database connections
  //     await DatabaseProvider.closeDatabase();
  //
  //     // Clear any cached data if needed
  //     print("Database repository cleanup completed");
  //   } catch (e) {
  //     print("Error during cleanup: $e");
  //   }
  // }
// }
