-- Portfolio content schema for Mahmoud Adel's site + dashboard.
-- Idempotent: safe to run again on an existing project (adds missing columns).

create extension if not exists pgcrypto;

-- ---------- tables ----------
create table if not exists public.profile (
  id            int primary key default 1 check (id = 1),
  full_name     text,
  headline      text,
  hero_title    text,
  hero_subtitle text,
  bio           text,
  location      text,
  email         text,
  github_url    text,
  linkedin_url  text,
  avatar_url    text,
  availability  text,
  updated_at    timestamptz not null default now()
);
alter table public.profile add column if not exists hero_title_ar    text;
alter table public.profile add column if not exists hero_subtitle_ar text;
alter table public.profile add column if not exists bio_ar           text;
alter table public.profile add column if not exists availability_ar  text;

create table if not exists public.projects (
  id         uuid primary key default gen_random_uuid(),
  title      text not null,
  summary    text,
  tech       text[] not null default '{}',
  live_url   text,
  repo_url   text,
  image_url  text,
  featured   boolean not null default false,
  visible    boolean not null default true,
  sort       int not null default 0,
  updated_at timestamptz not null default now()
);
alter table public.projects add column if not exists category   text default 'Web';
alter table public.projects add column if not exists wide       boolean not null default false;
alter table public.projects add column if not exists problem    text;
alter table public.projects add column if not exists status     text;
alter table public.projects add column if not exists title_ar   text;
alter table public.projects add column if not exists summary_ar text;

create table if not exists public.skills (
  id       uuid primary key default gen_random_uuid(),
  name     text not null,
  category text,
  level    int,
  visible  boolean not null default true,
  sort     int not null default 0
);

create table if not exists public.timeline (
  id          uuid primary key default gen_random_uuid(),
  kind        text not null check (kind in ('experience', 'education')),
  title       text not null,
  org         text,
  period      text,
  description text,
  visible     boolean not null default true,
  sort        int not null default 0
);
alter table public.timeline add column if not exists title_ar       text;
alter table public.timeline add column if not exists org_ar         text;
alter table public.timeline add column if not exists description_ar text;

create table if not exists public.beyond (
  id             uuid primary key default gen_random_uuid(),
  title          text not null,
  subtitle       text,
  description    text,
  visible        boolean not null default true,
  sort           int not null default 0,
  title_ar       text,
  subtitle_ar    text,
  description_ar text
);

-- ---------- row level security ----------
alter table public.profile  enable row level security;
alter table public.projects enable row level security;
alter table public.skills   enable row level security;
alter table public.timeline enable row level security;
alter table public.beyond   enable row level security;

drop policy if exists "public read profile"  on public.profile;
drop policy if exists "public read projects" on public.projects;
drop policy if exists "public read skills"   on public.skills;
drop policy if exists "public read timeline" on public.timeline;
drop policy if exists "public read beyond"   on public.beyond;
create policy "public read profile"  on public.profile  for select using (true);
create policy "public read projects" on public.projects for select using (true);
create policy "public read skills"   on public.skills   for select using (true);
create policy "public read timeline" on public.timeline for select using (true);
create policy "public read beyond"   on public.beyond   for select using (true);

drop policy if exists "auth write profile"  on public.profile;
drop policy if exists "auth write projects" on public.projects;
drop policy if exists "auth write skills"   on public.skills;
drop policy if exists "auth write timeline" on public.timeline;
drop policy if exists "auth write beyond"   on public.beyond;
create policy "auth write profile"  on public.profile  for all to authenticated using (true) with check (true);
create policy "auth write projects" on public.projects for all to authenticated using (true) with check (true);
create policy "auth write skills"   on public.skills   for all to authenticated using (true) with check (true);
create policy "auth write timeline" on public.timeline for all to authenticated using (true) with check (true);
create policy "auth write beyond"   on public.beyond   for all to authenticated using (true) with check (true);

-- ---------- privileges ----------
grant usage on schema public to anon, authenticated;
grant select on public.profile, public.projects, public.skills, public.timeline, public.beyond to anon;
grant select, insert, update, delete on public.profile, public.projects, public.skills, public.timeline, public.beyond to authenticated;
-- Generated from content/seed.json by scripts/build_seed.py
begin;

insert into public.profile (id, full_name, headline, hero_title, hero_subtitle, bio, location, email, github_url, linkedin_url, avatar_url, availability, hero_title_ar, hero_subtitle_ar, bio_ar, availability_ar) values (
  1, 'Mahmoud Adel', 'Frontend Developer', 'Building digital experiences. Solving real problems.', 'I''m Mahmoud Adel, a frontend developer and second-year Information Technology student at Delta Technological University. I build responsive web interfaces and small software products with a focus on usability and clean execution.', 'I build for the web with HTML, CSS and JavaScript: landing pages, dashboards and small apps, most of them live on GitHub Pages. I''m in my second year of Information Technology at Delta Technological University and a Co-Lead at GDG On Campus DTU, where I help run student tech sessions and produced the community''s launch content. Alongside my coursework I build for clients: an Arabic printing platform, a marketing agency site, a restaurant site and a clothing store.', 'Cairo, Egypt', 'mahmoudadel123hb@gmail.com', 'https://github.com/mahmoud123hb', 'https://www.linkedin.com/in/mahmoud-adel-7528bb375/', 'https://mahmoud123hb.github.io/Portfolio1/me.jpg', 'Open to frontend internships, junior roles and freelance work', 'أبني تجارب رقمية. وأحل مشاكل حقيقية.', 'أنا محمود عادل، مطوّر واجهات أمامية وطالب في السنة الثانية بكلية تكنولوجيا المعلومات، جامعة الدلتا التكنولوجية. أبني واجهات ويب متجاوبة ومنتجات برمجية صغيرة بتركيز على سهولة الاستخدام وجودة التنفيذ.', 'أبني للويب بـ HTML وCSS وJavaScript: صفحات هبوط، لوحات تحكم، وتطبيقات صغيرة، معظمها منشور وشغّال على GitHub Pages. أنا في السنة الثانية بكلية تكنولوجيا المعلومات بجامعة الدلتا التكنولوجية، وCo-Lead في GDG On Campus DTU، حيث أساعد في تنظيم جلسات الطلاب وأنتجت محتوى إطلاق المجتمع. وبجانب الدراسة أبني لعميل: منصة طباعة عربية، وموقع وكالة تسويق، وموقع مطعم، ومتجر ملابس.', 'متاح لتدريب أو وظيفة junior أو عمل حر'
) on conflict (id) do update set
  full_name = excluded.full_name,
  headline = excluded.headline,
  hero_title = excluded.hero_title,
  hero_subtitle = excluded.hero_subtitle,
  bio = excluded.bio,
  location = excluded.location,
  email = excluded.email,
  github_url = excluded.github_url,
  linkedin_url = excluded.linkedin_url,
  avatar_url = excluded.avatar_url,
  availability = excluded.availability,
  hero_title_ar = excluded.hero_title_ar,
  hero_subtitle_ar = excluded.hero_subtitle_ar,
  bio_ar = excluded.bio_ar,
  availability_ar = excluded.availability_ar;

delete from public.projects;
insert into public.projects (title, category, wide, featured, visible, sort, summary, problem, tech, status, live_url, repo_url, image_url, title_ar, summary_ar) values ('LifeDrop', 'Desktop · Product', true, true, true, 1, 'A four-part blood-donation system: a Qt desktop app for donors and requests, a Python server, a web portal, and a Supabase database behind all three.', 'Matching a donor to a blood request runs on phone calls and paper lists, so a match that should take minutes takes hours.', array['C++ / Qt','Python','Supabase','Web portal']::text[], 'Personal project · source not public', null, null, null, null, 'نظام تبرع بالدم من أربعة أجزاء: تطبيق سطح مكتب بـ Qt لإدارة المتبرعين والطلبات، وسيرفر Python، وبوابة ويب، وقاعدة بيانات Supabase تربط الثلاثة.');
insert into public.projects (title, category, wide, featured, visible, sort, summary, problem, tech, status, live_url, repo_url, image_url, title_ar, summary_ar) values ('Gym Management System', 'Desktop · Coursework', false, true, true, 2, 'A desktop application with a Qt interface over an SQL database, built for my C++ course project.', 'A gym''s memberships, subscriptions and payments tracked by hand in notebooks.', array['C++ / Qt','SQL']::text[], 'Coursework', null, null, null, null, 'تطبيق سطح مكتب بواجهة Qt فوق قاعدة بيانات SQL، لمشروع مادة C++.');
insert into public.projects (title, category, wide, featured, visible, sort, summary, problem, tech, status, live_url, repo_url, image_url, title_ar, summary_ar) values ('PER VISION', 'Web', false, false, true, 3, 'Marketing and sales agency site: positioning, services and a landing flow built to bring in leads.', 'An agency that sells marketing systems needs a site that practises what it sells.', array['HTML','CSS','JavaScript']::text[], null, 'https://mahmoud123hb.github.io/PER-VISION/', 'https://github.com/mahmoud123hb/PER-VISION', null, null, 'موقع لوكالة تسويق ومبيعات: تموضع، خدمات، وصفحة هبوط مصممة لجذب العملاء.');
insert into public.projects (title, category, wide, featured, visible, sort, summary, problem, tech, status, live_url, repo_url, image_url, title_ar, summary_ar) values ('Egyprint', 'Web', false, false, true, 4, 'Arabic-first online printing platform: custom print products, an ordering flow and a marketing front page.', 'Ordering custom print in Egypt means a phone call and a WhatsApp file. This makes it a product page instead.', array['HTML','CSS','JavaScript']::text[], null, 'https://mahmoud123hb.github.io/Egyprint/', 'https://github.com/mahmoud123hb/Egyprint', null, null, 'منصة طباعة عربية: منتجات طباعة مخصصة، خطوات طلب، وصفحة تعريفية للمنصة.');
insert into public.projects (title, category, wide, featured, visible, sort, summary, problem, tech, status, live_url, repo_url, image_url, title_ar, summary_ar) values ('WeCan', 'Web', false, false, true, 5, 'Arabic platform supporting people with disabilities and their families: education, opportunities and community.', 'Support for people with disabilities is scattered across pages and groups; this puts it in one place.', array['HTML','CSS','JavaScript']::text[], null, 'https://mahmoud123hb.github.io/WeCan/', 'https://github.com/mahmoud123hb/WeCan', null, null, 'منصة عربية لدعم أصحاب الهمم وأسرهم: تعليم، فرص، ومجتمع.');
insert into public.projects (title, category, wide, featured, visible, sort, summary, problem, tech, status, live_url, repo_url, image_url, title_ar, summary_ar) values ('EVOLVE', 'Web', false, false, true, 6, 'Landing page for an AI-powered learning platform for children, with programme, teachers and pricing sections.', 'A new education product has one screen to explain what it does and why a parent should trust it.', array['HTML','CSS','JavaScript']::text[], null, 'https://mahmoud123hb.github.io/evolve/', 'https://github.com/mahmoud123hb/evolve', null, null, 'صفحة هبوط لمنصة تعليمية للأطفال مدعومة بالذكاء الاصطناعي، بأقسام البرنامج والمدرسين والأسعار.');
insert into public.projects (title, category, wide, featured, visible, sort, summary, problem, tech, status, live_url, repo_url, image_url, title_ar, summary_ar) values ('Cable Monitoring System', 'Web', false, false, true, 7, 'Monitoring dashboard that tracks temperature and current for each cable and flags it as safe, warning or danger.', 'A cable that runs hot is a fire risk nobody sees until it fails.', array['HTML','CSS','JavaScript']::text[], null, 'https://mahmoud123hb.github.io/cable/', 'https://github.com/mahmoud123hb/cable', null, null, 'لوحة متابعة تقيس حرارة وتيار كل كابل وتصنّفه آمن أو تحذير أو خطر.');
insert into public.projects (title, category, wide, featured, visible, sort, summary, problem, tech, status, live_url, repo_url, image_url, title_ar, summary_ar) values ('Fingerprint Attendance', 'Web', false, false, true, 8, 'Attendance dashboard: sections, present students, students without a fingerprint, and notifications.', 'Attendance sheets tell you who came yesterday. A dashboard tells you who is missing a fingerprint today.', array['HTML','CSS','JavaScript']::text[], null, 'https://mahmoud123hb.github.io/Fingerprint/', 'https://github.com/mahmoud123hb/Fingerprint', null, null, 'لوحة حضور: الأقسام، الطلاب الحاضرون، من لم يُسجّل بصمته، والتنبيهات.');
insert into public.projects (title, category, wide, featured, visible, sort, summary, problem, tech, status, live_url, repo_url, image_url, title_ar, summary_ar) values ('K7G', 'Web', false, false, true, 9, 'Arabic menswear store front: a seasonal collection, product grid and a shopping flow.', 'A clothing brand with no store needs a front page that looks like the brand, not a template.', array['HTML','CSS','JavaScript']::text[], null, 'https://mahmoud123hb.github.io/K7G/', 'https://github.com/mahmoud123hb/K7G', null, null, 'واجهة متجر ملابس رجالية: كولكشن موسمي، شبكة منتجات، وخطوات شراء.');
insert into public.projects (title, category, wide, featured, visible, sort, summary, problem, tech, status, live_url, repo_url, image_url, title_ar, summary_ar) values ('The Golden Plate', 'Web', false, false, true, 10, 'Fine dining restaurant site: menu, story and a reservation call to action.', 'A restaurant site has to make you hungry before it tells you the address.', array['HTML','CSS','JavaScript']::text[], null, 'https://mahmoud123hb.github.io/restrant1/', 'https://github.com/mahmoud123hb/restrant1', null, null, 'موقع مطعم فاخر: المنيو، القصة، ودعوة للحجز.');
insert into public.projects (title, category, wide, featured, visible, sort, summary, problem, tech, status, live_url, repo_url, image_url, title_ar, summary_ar) values ('AutoReviews', 'Web', false, false, true, 11, 'Editorial car review site: review cards, brand sections and buying guides.', 'Car reviews online are either adverts or forums. This reads like a magazine.', array['HTML','CSS','JavaScript']::text[], null, 'https://mahmoud123hb.github.io/AutoReviews/', 'https://github.com/mahmoud123hb/AutoReviews', null, null, 'موقع مراجعات سيارات بأسلوب مجلة: كروت مراجعات، أقسام ماركات، وأدلة شراء.');
insert into public.projects (title, category, wide, featured, visible, sort, summary, problem, tech, status, live_url, repo_url, image_url, title_ar, summary_ar) values ('DB Quiz', 'Tool', false, false, true, 12, 'An 89-question database quiz: instant right or wrong, the full correct answer when you miss, a score and a restart.', 'Studying from a question sheet tells you nothing until the exam does.', array['HTML','CSS','JavaScript']::text[], null, 'https://mahmoud123hb.github.io/db-quiz/', 'https://github.com/mahmoud123hb/db-quiz', null, null, 'اختبار قواعد بيانات من ٨٩ سؤالًا: تصحيح فوري، الإجابة الصحيحة كاملة عند الخطأ، ودرجة في الآخر.');
insert into public.projects (title, category, wide, featured, visible, sort, summary, problem, tech, status, live_url, repo_url, image_url, title_ar, summary_ar) values ('Forever Us', 'Tool', false, false, true, 13, 'A shareable digital gift page for couples: welcome screen, memories and a love letter, in Arabic.', 'A gift you can send by link, that the other person opens once and keeps.', array['HTML','CSS','JavaScript']::text[], null, 'https://mahmoud123hb.github.io/forever/', 'https://github.com/mahmoud123hb/forever', null, null, 'صفحة هدية رقمية تُشارَك بلينك: ترحيب، ذكريات، ورسالة حب، بالعربي.');
insert into public.projects (title, category, wide, featured, visible, sort, summary, problem, tech, status, live_url, repo_url, image_url, title_ar, summary_ar) values ('To-Do', 'Tool', false, false, true, 14, 'Task app with categories, due dates and priorities.', 'Most task apps are heavier than the task.', array['HTML','CSS','JavaScript']::text[], null, 'https://mahmoud123hb.github.io/To-Do/', 'https://github.com/mahmoud123hb/To-Do', null, null, 'تطبيق مهام بتصنيفات ومواعيد وأولويات.');
insert into public.projects (title, category, wide, featured, visible, sort, summary, problem, tech, status, live_url, repo_url, image_url, title_ar, summary_ar) values ('Tasbeeh', 'Tool', false, false, true, 15, 'Electronic tasbih counter with themes and a running total.', 'A counter that works with one thumb and never resets by accident.', array['HTML','CSS','JavaScript']::text[], null, 'https://mahmoud123hb.github.io/Tasbeeh/', 'https://github.com/mahmoud123hb/Tasbeeh', null, null, 'سبحة إلكترونية بثيمات ومجموع تراكمي.');
insert into public.projects (title, category, wide, featured, visible, sort, summary, problem, tech, status, live_url, repo_url, image_url, title_ar, summary_ar) values ('Calculator', 'Tool', false, false, true, 16, 'A four-operation calculator in vanilla JavaScript.', 'The first thing I ever shipped, and still the cleanest test of the basics.', array['HTML','CSS','JavaScript']::text[], null, 'https://mahmoud123hb.github.io/Calculator/', 'https://github.com/mahmoud123hb/Calculator', null, null, 'آلة حاسبة بأربع عمليات بـ JavaScript.');
insert into public.projects (title, category, wide, featured, visible, sort, summary, problem, tech, status, live_url, repo_url, image_url, title_ar, summary_ar) values ('Guess the Number', 'Tool', false, false, true, 17, 'Number guessing game with an attempt counter.', 'A small game to practise state and feedback in the browser.', array['HTML','CSS','JavaScript']::text[], null, 'https://mahmoud123hb.github.io/Guess/', 'https://github.com/mahmoud123hb/Guess', null, null, 'لعبة تخمين رقم مع عدّاد محاولات.');

delete from public.skills;
insert into public.skills (name, category, level, visible, sort) values ('HTML5', 'Languages', 0, true, 1);
insert into public.skills (name, category, level, visible, sort) values ('CSS3', 'Languages', 0, true, 2);
insert into public.skills (name, category, level, visible, sort) values ('JavaScript (ES6+)', 'Languages', 0, true, 3);
insert into public.skills (name, category, level, visible, sort) values ('React.js', 'Languages', 0, true, 4);
insert into public.skills (name, category, level, visible, sort) values ('C++', 'Languages', 0, true, 5);
insert into public.skills (name, category, level, visible, sort) values ('Responsive web design', 'Frontend', 0, true, 6);
insert into public.skills (name, category, level, visible, sort) values ('Bootstrap', 'Frontend', 0, true, 7);
insert into public.skills (name, category, level, visible, sort) values ('DOM & browser APIs', 'Frontend', 0, true, 8);
insert into public.skills (name, category, level, visible, sort) values ('REST APIs & JSON', 'Frontend', 0, true, 9);
insert into public.skills (name, category, level, visible, sort) values ('Qt (desktop UI)', 'Software', 0, true, 10);
insert into public.skills (name, category, level, visible, sort) values ('SQL & databases', 'Software', 0, true, 11);
insert into public.skills (name, category, level, visible, sort) values ('Git & GitHub', 'Tools', 0, true, 12);
insert into public.skills (name, category, level, visible, sort) values ('GitHub Pages', 'Tools', 0, true, 13);
insert into public.skills (name, category, level, visible, sort) values ('VS Code', 'Tools', 0, true, 14);
insert into public.skills (name, category, level, visible, sort) values ('Linux basics', 'Tools', 0, true, 15);
insert into public.skills (name, category, level, visible, sort) values ('Team leadership', 'Working', 0, true, 16);
insert into public.skills (name, category, level, visible, sort) values ('Problem solving', 'Working', 0, true, 17);

delete from public.timeline;
insert into public.timeline (kind, title, org, period, description, visible, sort, title_ar, org_ar, description_ar) values ('experience', 'Co-Lead', 'GDG On Campus · Delta Technological University', 'Dec 2025 — present', 'Organising and supporting student tech activities and sessions, coordinating events and workshops with the organising team, and keeping communication flowing between teams and members.', true, 1, 'Co-Lead', 'GDG On Campus · جامعة الدلتا التكنولوجية', 'تنظيم ودعم أنشطة وجلسات الطلاب التقنية، والتنسيق مع فريق التنظيم في الفعاليات والورش، والحفاظ على التواصل بين الفرق والأعضاء.');
insert into public.timeline (kind, title, org, period, description, visible, sort, title_ar, org_ar, description_ar) values ('experience', 'Freelance frontend developer', 'Self-employed · Egypt', '2026 — present', 'Building and shipping client sites end to end: an Arabic printing platform, a marketing agency site, a restaurant site and a clothing store.', true, 2, 'مطوّر واجهات أمامية مستقل', 'عمل حر · مصر', 'بناء وتسليم مواقع عملاء من البداية للنهاية: منصة طباعة عربية، وموقع وكالة تسويق، وموقع مطعم، ومتجر ملابس.');
insert into public.timeline (kind, title, org, period, description, visible, sort, title_ar, org_ar, description_ar) values ('education', 'B.Tech, Information Technology', 'Delta Technological University · Egypt', '2025 — 2029', 'Second year. Coursework in web programming, databases, C++, operating systems and digital engineering.', true, 3, 'بكالوريوس تكنولوجيا المعلومات', 'جامعة الدلتا التكنولوجية · مصر', 'السنة الثانية. مواد: برمجة الويب، قواعد البيانات، C++، أنظمة التشغيل، والهندسة الرقمية.');

delete from public.beyond;
insert into public.beyond (title, subtitle, description, visible, sort, title_ar, subtitle_ar, description_ar) values ('GDG On Campus DTU', 'Community & media', 'Co-Lead since December 2025. I produced the group''s launch content — the script, the promo videos and the community site — and I help run the student sessions.', true, 1, 'GDG On Campus DTU', 'مجتمع ومحتوى', 'Co-Lead من ديسمبر ٢٠٢٥. أنتجت محتوى إطلاق المجتمع: السكريبت، الفيديوهات الترويجية، وموقع المجتمع، وأساعد في تنظيم جلسات الطلاب.');
insert into public.beyond (title, subtitle, description, visible, sort, title_ar, subtitle_ar, description_ar) values ('Forever Us', 'Digital product', 'A small brand for personalised digital gifts. I designed and built the product site, and made the promo videos that sell it.', true, 2, 'Forever Us', 'منتج رقمي', 'براند صغير للهدايا الرقمية المخصصة. صممت وبنيّت موقع المنتج، وصنعت الفيديوهات الترويجية له.');
insert into public.beyond (title, subtitle, description, visible, sort, title_ar, subtitle_ar, description_ar) values ('Tabsira', 'Content & video', 'A Quran reels page I run: one ayah per reel, a calm background, the reciter''s name on screen and a short reflection — published daily to Facebook, YouTube and TikTok.', true, 3, 'تبصرة', 'محتوى وفيديو', 'صفحة ريلز قرآنية أديرها: آية في كل ريل، خلفية هادئة، اسم القارئ على الشاشة، وسطر تدبّر قصير — تُنشر يوميًا على فيسبوك ويوتيوب وتيك توك.');

commit;
