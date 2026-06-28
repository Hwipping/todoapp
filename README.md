# 카테고리 Todo 웹앱

Supabase의 `categories`, `todos` 테이블을 사용하는 단일 HTML Todo 웹앱입니다.

## 1. Supabase 테이블 만들기
Supabase SQL Editor에서 [todo-supabase-schema.sql](/Users/hwipping/Documents/Todo앱/docs/todo-supabase-schema.sql)을 실행합니다.

카테고리 통계를 View로 쓰려면 [category_stats_view.sql](/Users/hwipping/Documents/Todo앱/docs/category_stats_view.sql)도 이어서 실행합니다.

## 2. Supabase 연결 정보
[index.html](/Users/hwipping/Documents/Todo앱/index.html)에 Supabase Project URL과 anon public key가 설정되어 있습니다.

```js
const SUPABASE_URL = 'https://ctjnpehsiawfrnnqahbq.supabase.co';
const SUPABASE_ANON_KEY = 'anon public key';
```

`service_role key`는 브라우저 HTML에 절대 넣지 않습니다.

## 3. 실행 방법
HTML 파일을 직접 열어도 되지만, 로컬 서버로 확인하는 방법이 가장 안정적입니다.

```bash
python3 -m http.server 8000
```

브라우저에서 `http://localhost:8000`을 엽니다.

## 4. 확인 방법
- 카테고리를 추가하면 Supabase `categories` 테이블에 저장됩니다.
- 할 일을 추가하면 Supabase `todos` 테이블에 저장됩니다.
- 새로고침하거나 화면 오른쪽 위 새로고침 버튼을 누르면 Supabase에서 다시 불러옵니다.
- 할 일 목록에는 이미 불러온 `categories` 데이터를 사용해 카테고리 이름을 표시합니다.
- 완료 체크 시 `checked`와 `completed_at`이 업데이트됩니다.
- 삭제 시 `todos` 테이블에서 삭제됩니다.
- 날짜 이동 버튼으로 기준 날짜를 바꾸면 밀린 할 일과 선택한 날짜의 할 일이 다시 계산됩니다.
- 카테고리 통계는 `category_stats` View를 일반 테이블처럼 조회합니다.
