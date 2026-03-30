import 'package:hiddify/features/smart_routing/model/routing_rules.dart';

const defaultRoutingRules = RoutingRules(
  version: 1,
  bypassPackages: [
    'ru.sberbankmobile',
    'com.idamob.tinkoff.android',
    'ru.alfabank.mobile.android',
    'ru.vtb24.mobilebanking.android',
    'ru.gosuslugi.pos',
    'ru.fns.lkfl',
    'ru.russianpost.tracking.android',
    'ru.mfc.mydc',
  ],
  bypassDomains: [
    '*.gosuslugi.ru',
    '*.mos.ru',
    '*.nalog.ru',
    '*.pfr.gov.ru',
    '*.fss.ru',
    '*.rosreestr.gov.ru',
    '*.cbr.ru',
    '*.sberbank.ru',
    '*.tinkoff.ru',
    '*.vtb.ru',
    '*.alfabank.ru',
    '*.gazprombank.ru',
    '*.raiffeisen.ru',
    '*.open.ru',
    '*.esia.gosuslugi.ru',
  ],
  bypassIps: [],
  updatedAt: '2026-03-30T12:00:00Z',
);
