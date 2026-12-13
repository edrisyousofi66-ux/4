import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:rate_now/features/home/providers/home_providers.dart';
import 'package:rate_now/features/market/presentation/widgets/rate_card.dart';
import 'package:rate_now/core/utils/number_formatter.dart';
import 'package:rate_now/core/utils/time_format.dart';
import 'package:rate_now/features/market/domain/market_rate.dart';
import 'package:rate_now/features/market/domain/rate_enums.dart';
import 'package:rate_now/l10n/app_strings.dart';

class HomePage extends ConsumerWidget {
 const HomePage({super.key});
 @override Widget build(BuildContext context, WidgetRef ref) {
  final s=context.s; final theme=Theme.of(context); final rates=ref.watch(featuredRatesProvider); final dabAsync=ref.watch(dabReferenceRatesProvider);
  return Scaffold(appBar:AppBar(title:Text(s.appName),actions:[IconButton(tooltip:'هشدارها',onPressed:()=>context.push('/alerts'),icon:const Icon(Icons.notifications_none))]),
   body:SingleChildScrollView(padding:const EdgeInsets.fromLTRB(16,8,16,24),child:Column(crossAxisAlignment:CrossAxisAlignment.stretch,children:[
    Text(s.homeRatesTitle,style:theme.textTheme.headlineSmall?.copyWith(fontWeight:FontWeight.w700)),
    const SizedBox(height:4),Text(s.homeRatesSubtitle,style:theme.textTheme.bodyMedium?.copyWith(color:theme.colorScheme.onSurfaceVariant)),
    const SizedBox(height:12),Card(child:Padding(padding:const EdgeInsets.all(14),child:Row(children:[const Icon(Icons.info_outline),const SizedBox(width:10),Expanded(child:Text('نرخ‌های زنده هنوز به منبع معتبر متصل نشده‌اند. اطلاعات ناموجود به‌جای قیمت ساختگی نمایش داده می‌شود.'))]))),
    const SizedBox(height:12),
    _DabReferenceCard(ratesAsync: dabAsync),
    const SizedBox(height:12),for(final rate in rates)...[RateCard(rate:rate),const SizedBox(height:12)],
    const SizedBox(height:8),Text('خدمات RATE NOW',style:theme.textTheme.titleLarge),const SizedBox(height:8),
    Wrap(spacing:8,runSpacing:8,children:[_Quick('تبدیل ارز',Icons.currency_exchange,()=>context.go('/converter')),_Quick('قیمت طلا',Icons.workspace_premium,()=>context.go('/gold')),_Quick('ماشین‌حساب',Icons.calculate,()=>context.go('/calculator')),_Quick('هشدار قیمت',Icons.notifications,()=>context.push('/alerts'))]),
    const SizedBox(height:20),OutlinedButton.icon(onPressed:()=>_advertise(context),icon:const Icon(Icons.campaign_outlined),label:const Text('درخواست تبلیغات در RATE NOW')),
   ])));
 }
 void _advertise(BuildContext context){ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('برای تبلیغات در واتساپ با شماره +93730334617 تماس بگیرید.')));}
}
class _Quick extends StatelessWidget{const _Quick(this.title,this.icon,this.onTap);final String title;final IconData icon;final VoidCallback onTap;@override Widget build(BuildContext context)=>ActionChip(avatar:Icon(icon),label:Text(title),onPressed:onTap);}


class _DabReferenceCard extends StatelessWidget {
 const _DabReferenceCard({required this.ratesAsync});
 final AsyncValue<List<MarketRate>> ratesAsync;

 @override
 Widget build(BuildContext context) {
  final theme=Theme.of(context); final scheme=theme.colorScheme;
  return Card(
   elevation:0,
   shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(16),side:BorderSide(color:scheme.outlineVariant)),
   child:Padding(
    padding:const EdgeInsets.all(16),
    child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
     Row(children:[
      const Icon(Icons.account_balance_outlined),
      const SizedBox(width:8),
      Expanded(child:Text('نرخ‌های مرجع بانک مرکزی افغانستان',style:theme.textTheme.titleMedium?.copyWith(fontWeight:FontWeight.w700))),
      const Chip(label:Text('منبع رسمی')),
     ]),
     const SizedBox(height:6),
     Text('نرخ روزانهٔ مرجع؛ نه نرخ نقدی خریدوفروش صرافی‌ها.',style:theme.textTheme.bodySmall?.copyWith(color:scheme.onSurfaceVariant)),
     const SizedBox(height:12),
     ratesAsync.when(
      loading:()=>const LinearProgressIndicator(),
      error:(_,__)=>Text('اطلاعات فعلاً دریافت نشد. اتصال اینترنت را بررسی کنید.',style:theme.textTheme.bodyMedium),
      data:(rates){
       if(rates.isEmpty) return Text('اطلاعات فعلاً در دسترس نیست.',style:theme.textTheme.bodyMedium);
       return Column(children:[
        for(final rate in rates)
         Padding(
          padding:const EdgeInsets.symmetric(vertical:7),
          child:Row(children:[
           SizedBox(width:62,child:Text(rate.base.code,style:theme.textTheme.titleSmall?.copyWith(fontWeight:FontWeight.w700))),
           Expanded(child:Text('۱ ${rate.base.code}',style:theme.textTheme.bodyMedium)),
           Text('${NumberFormatter(context.digitStyle).format(rate.value!,maxFractionDigits:4,minFractionDigits:2)} AFN',style:theme.textTheme.titleSmall?.copyWith(fontWeight:FontWeight.w700)),
           if(rate.status==RateStatus.stale) ...[
            const SizedBox(width:5),
            const Icon(Icons.warning_amber_rounded,size:16,color:Colors.orange),
           ],
          ]),
         ),
        const Divider(height:16),
        Align(alignment:Alignment.centerLeft,child:Text('منبع: Da Afghanistan Bank از طریق Frankfurter',style:theme.textTheme.bodySmall)),
        if(rates.first.publishedAt!=null)
         Align(alignment:Alignment.centerLeft,child:Text('تاریخ داده: ${formatTimestamp(rates.first.publishedAt!,context.digitStyle)}',style:theme.textTheme.bodySmall)),
       ]);
      },
     ),
    ]),
   ),
  );
 }
}
