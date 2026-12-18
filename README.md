# MY MONTHLY BUDGET

사진 속 계좌별 지출표를 기반으로 만든 개인 월 예산 웹앱입니다.

## 포함 기능
- 이메일 회원가입 / 로그인 (Supabase Auth)
- 월별 항목 조회 및 저장
- 계좌별 자동 소계, 전체 합계
- 고정지출 / 생활비 / 투자 분류
- 항목 추가, 수정, 삭제
- 소계 제외 항목 괄호 표시
- 계좌별 지출 비중 시각화
- CSV 내보내기
- 모바일 반응형 화면

## 1. Supabase 설정
1. https://supabase.com 에서 새 프로젝트를 만듭니다.
2. 프로젝트의 SQL Editor를 엽니다.
3. 동봉된 `supabase.sql` 전체를 붙여넣고 실행합니다.
4. Project Settings → API에서 Project URL과 anon/public key를 복사합니다.
   - 브라우저에 넣는 키는 anon 또는 publishable key만 사용하세요.
   - service_role / secret key는 절대 입력하거나 공개하지 마세요.
5. Authentication → URL Configuration에서 배포 후 사이트 URL을 추가합니다.

## 2. 실행
`index.html`을 브라우저에서 열어도 됩니다. Supabase URL과 anon key를 입력해 저장한 다음 이메일로 회원가입/로그인합니다.
정적 호스팅에서는 파일을 업로드하면 됩니다.

## 3. Vercel 배포
가장 간단한 방법:
1. 이 폴더의 파일을 GitHub 저장소에 업로드합니다.
2. https://vercel.com 에서 해당 저장소를 Import 합니다.
3. Framework Preset은 Other, Build Command는 비워두고 Output Directory는 `.` 로 설정합니다.
4. Deploy를 누릅니다.
5. 발급된 URL을 Supabase Authentication → URL Configuration의 Site URL 및 Redirect URLs에 추가합니다.

## 4. 사진 속 기본 데이터
앱에 로그인한 뒤 우측 하단의 `사진 속 예시 데이터 불러오기`를 누르면 선택한 월에 샘플 데이터가 추가됩니다.
2026-12 기본:
- 신한: 월세+관리비 470,000 / 노조회비 10,000 / 폰요금 13,100
- 국민1: 공과금 40,000 / 운전자보험 10,000 / 카카오톡 서랍 1,900 / 학자금 대출 상환 18,000 / 당비 10,000 (소계 제외)
- 국민2: DB 보험료 78,210
- SC: 유튜브 프리미엄 라이트 8,500
- 토스: 생활비 700,000

당비는 이미지에서 괄호로 표기된 점을 반영해 소계 제외로 등록됩니다. 따라서 국민1 소계는 69,900원, 고정지출 합계는 649,710원, 생활비 포함 전체 합계는 1,349,710원입니다.

## 보안 안내
- 테이블에 RLS(Row Level Security)를 활성화하고 사용자별 정책을 적용합니다.
- Supabase anon/public key는 공개 클라이언트에 사용 가능한 키이며, 데이터 보호는 RLS 정책이 담당합니다.
- service_role 키를 프론트엔드에 넣지 마세요.
- 실제 금융 계좌번호, 비밀번호, 인증정보는 입력하지 마세요.
