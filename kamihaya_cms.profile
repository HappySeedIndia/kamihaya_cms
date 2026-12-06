<?php

/**
 * @file
 * Hooks for the kamihaya_cms install profile.
 */

/**
 * Implements hook_install_tasks_alter().
 */
function kamihaya_cms_install_tasks_alter(array &$tasks) {
  // Decorate the site configuration form to allow the user to configure their
  // shield settings at install time. Disabled:
  // @code
  // $tasks['install_configure_form']['function'] = AccountSettingsForm::class;
  // @endcode
}

/**
 * Implements hook_modules_installed().
 */
function kamihaya_cms_modules_installed($modules) {
  // Disabled:
  // @code
  // if (\Drupal::state()
  //   ->get('system_test.verbose_module_hooks')) {
  //   foreach ($modules as $module) {
  //     drupal_set_message(t('hook_modules_installed fired for @module', array(
  //       '@module' => $module,
  //     )));
  //   }
  // }
  // @endcode
  // @todo Import default content. Due to an error while importing default
  //   content, move it inside the hooks:
  // @code
  // \Drupal::service('module_installer')->install(['kamihaya_cms_default_content']);
  // @endcode
}
