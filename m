Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797708679;
	b=X7ag0SS9ZTlcFOw9OA9Bsap2MtHvnsP8tenOW2GDn3Hkq0t/Da9kWlsWZu4Z4L5P0sNu
	 W2bygoY17czYpXaCF2yWDVFOfC4zdrodCsu1D7ruovrGwxDcmf1EFga5qSpvrPxjOcLjN
	 9LUdR76CsuDvV7YxpfqMS8aKNCIOkUTLP8ktiRUw40D2RJiRaAeifYNkZGrJA8xrzjPvh
	 97gBb1H4JfwiT0vfnMF7Ra3vVIA5lRbYQuaCA1CQcOVPMFPJcadeqDu+bhwg758DK//6c
	 bZnlQw/shz7XTnY84JUZHZtRK/hBWRT2JsKcePDhn5nJbQBdMD8XW2iPFScz8gZFTOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797708679;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=dhJI2c1NzIgvJ04osr8r/EJr1aRCYRnFn3zmCdvLMTA=;
	b=3aa6ORY57//zy2VMiMqTB3TVAQTYOQncD3K0M0YIuTYLqEcTuYgxyo14ExsC0B4T6mA7
	 hld5uJ2x199wnvG+3TmzbAeaO/KkHibj2oGahagkqg0p+Xu+TRWxuwqnmO4lMsVYUFB46
	 y1/IO3mxIvFWGqHES3F7fGxQ69YyMnvyQYH0dcEISVNVtEo6xlS2MoSIYDzy3ThASYTQ4
	 EvfK0aKqimZ0IHKklXAqGgY8KJzDD/Iga7GGdc8tZa0BeHKP9wYVVxrjQb5aNkfxeTJUw
	 zstkAVh4nzyPsmg8TWA8i1EBDbBTxJ6xUKrmgXE5Yx6skXBxB3g7PoCylgqte5je9dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YgCFbsBg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF438606A32F;
	Sat, 19 Dec 2026 19:31:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YgCFbsBg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 076891F000D9;
	Sat, 19 Dec 2026 19:31:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797708679;
	bh=dhJI2c1NzIgvJ04osr8r/EJr1aRCYRnFn3zmCdvLMTA=;
	h=From:To:Cc:Subject:Date;
	b=YgCFbsBgPLLTnrpFir16VxnqCYJNEDw917revfYQCHplSFwZ/3xzCPBeaAaiu/BLH
	 k7OmgReBZbyYSJsairH/1D19N9L3H0Eq5N3XAPCde4r7RE9PG+ivZJy4dSrQKMm27s
	 HfuG2+SBvIKFMBNMyaq3wu1BpydwABRsiBwOamLXP61b8mQwPDHIJwkKz4tnTfIAOQ
	 ea146AGWdN/83t2NgBU9YoGf13y57dHlotQwUTVBHGFsmcKJGcA1LtDyuiGovfD7W7
	 Ghyk8tNToZAOkfo3I2w3uUpxk6maU7hnB0dp08pcnXG30LeAqL3GGmfRJl0W1g/5gY
	 Ut2JnMeL4aLuA==
From: Miguel Ojeda <ojeda@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL] Rust for v7.5
Date: Sat, 19 Dec 2026 20:30:20 +0100
Message-ID: <20261219193021.127562-1-ojeda@kernel.org>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Linus,

This is the next round of the Rust support.

All commits have been in linux-next for 4 rounds or more.

I also did a test merge with your status from a couple hours ago, and it
looks good, without conflicts at the moment.

I am expecting two easy conflicts with the DRM tree, both in the Tyr
driver -- the resolutions in linux-next are fine:

  - https://lore.kernel.org/linux-next/axAbqV0pePZWqctY@sirena.org.uk/

  - https://lore.kernel.org/linux-next/ayAYwfckVFsvoKCT@sirena.org.uk/

Please pull for v7.5 -- thanks!

Cheers,
Miguel

The following changes since commit fe6ff8d5d675c01793b9f051d16055dd4aa75244:

  Linux 7.4-rc5 (2026-11-29 14:20:14 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/ojeda/linux.git tags/rust-7.5

for you to fetch changes up to 2938a4ce7d8908f00be484056e9783614de26fc1:

  Merge tag 'rxarray-v7.5' of git://git.kernel.org/pub/scm/linux/kernel/git/da.gomez/linux into rust-next (2026-12-15 11:45:35 +0100)

----------------------------------------------------------------
Rust changes for v7.5

Toolchain and infrastructure:

 - Generalize the 'build_error' crate into 'const_eval_select': a
   general-purpose crate which will be the home for everything that we
   want to behave differently depending on whether it is in const-eval
   or runtime, like the new 'assert_in_const_eval()'.

 - Fix silent traps when 'core' calls a prohibited intrinsic, e.g. for
   128-bit division. The stubs we have call 'panic!()', but since Rust
   1.79.0, 'rustc' turns 'panic!' into a trap in '#![compiler_builtins]'
   crates. Move the stubs out of there, so that we get a panic message
   again, including the name of the intrinsic.

   [ We still want upstream Rust to give us a way to have the compiler
   not generate those libcalls to begin with. ]

 - Implement '__aeabi_uldivmod()' for 32-bit arm on top of
   'div64_u64_rem()' to support printing 64-bit integers from 'core'
   instead of panicking. 'u64' division in kernel code still fails to
   link, as in C.

 - Pass '$(modkern_cflags)' when compiling inline-helper bitcode under
   the experimental 'CONFIG_RUST_INLINE_HELPERS=y' to avoid losing
   target-specific built-in and module codegen flags (if any).

 - Fix build error with 'CONFIG_GCC_PLUGIN_LATENT_ENTROPY=y' by
   disabling the plugin for 'bindgen'.

 - Fix 'modpost' warning and zero CRC for 'rust_build_error' with both
   'CONFIG_MODVERSIONS' and 'CONFIG_RUST_BUILD_ASSERT_ALLOW' enabled.

 - Omit the hidden visibility '#pragma' of 'linux/hidden.h' when calling
   'bindgen', since the tool ignores functions with hidden visibility.
   Nothing is affected today, but the errors can be very confusing when
   it does happen.

 - Clean obsolete 'bindgen' workaround for 'BTF_TYPE_TAG()'.

 - Clean obsolete libclang stack-init probe.

'kernel' crate:

 - New 'rxarray' module:

    "Add a Rust implementation of the XArray (rust/kernel/rxarray.rs),
     introduced as an experimental Rust reference implementation [1] of
     lib/xarray.c, as discussed at LPC26 [2]. This lets Rust users, such
     as the null block driver and possibly Tyr (under evaluation),
     experiment with and evaluate both implementations.

     The goal is to evaluate whether Rust helps with the most common
     class of XArray bugs, misuse of the API by its callers, such as the
     long-dormant page cache corruption that almost blocked the LBS work
     [3]. The RFC v1 cover letter has the full motivation, benchmark
     baseline and roadmap [4].

     This initial version supports store, load, load_mut and erase."

    Link: https://rust-for-linux.com/rust-reference-drivers/ [1]
    Link: https://lore.kernel.org/all/20261009212431.0-da.gomez@kernel.org/ [2]
    Link: https://lore.kernel.org/all/A5A976CB-DB57-4513-A700-656580488AB6@flyingcircus.io/ [3]
    Link: https://lore.kernel.org/all/20260923-rxarray-next-v1-0-92eedf185649@samsung.com/ [4]

 - 'alloc' module:

    - Collections:

       - Add 'ArrayVec', a fixed-capacity vector with embedded storage
         and support for in-place construction and element
         initialization.

       - Add 'RingBuffer', a fixed-capacity FIFO buffer generic over the
         backing allocator.

       - Add 'Vec::try_push_init()' and 'Vec::push_init()' for in-place
         element initialization with fallible and infallible
         initializers.

       - Check the 'length <= capacity' precondition in
         'Vec::from_raw_parts()' with a debug assertion for
         nonzero-sized elements.

    - Memalloc:

       - Add 'alloc_scope()' for per-task 'NoIo', 'NoFs', 'NoReclaim'
         and 'Pin' allocation policies, restoring the previous policies
         when the closure returns.

 - 'bug' module:

    - Add 'warn_on_once!'. Like 'WARN_ON_ONCE()', it warns once per call
      site and returns the condition every time.

    - To prepare for that, make the 'warn_flags!' macro take a 'bool'
      for 'once' instead of bug flags.

 - Add support for branch prediction hints: 'likely()', 'unlikely()' and
   'cold_path()' functions, e.g.:

       if unlikely(a < 0) {
           return 42;
       }

       match x {
           1 => 10,
           2 => 100,
           3 => { cold_path(); 1000 },
           _ => { cold_path(); 10000 },
       }

   They follow the 'core::hint' APIs (we actually vendor the upstream
   ones for now, to make them available in all versions we support).

   Use them in 'warn_on!', like the C side, as a first use case.

 - New 'math' module with 'div64_u64{,_round_up}()' helpers for 'u64'
   division, rounding down or up, without relying on compiler runtime
   functions on 32-bit architectures.

   Use them to fix the TH1520 PWM driver build error on 32-bit arm with
   'CONFIG_COMPILE_TEST=y'.

 - 'impl_flags' module:

    - Add bitwise OR operators ('|' and '|=') between the flag value
      enum and the underlying type, so that a flag value can be combined
      directly into an integer field of a C struct, e.g.:

          let mut lim: bindings::queue_limits = pin_init::zeroed();

          if self.write_cache {
              lim.features |= Feature::WriteCache;
          }

    - Add conversions: a 'From' implementation to convert from the flag
      value enum to the underlying type; and a 'TryFrom' one to convert
      from the underlying representation to the flag container type.

          let raw_read: u32 = Permission::Read.into();

          let parsed = Permissions::try_from(raw_read)?;
          assert!(parsed.contains(Permission::Read));

          assert_eq!(Permissions::try_from(1 << 7), Err(UnknownFlags));

      Drop the hand-written one in Tyr.

    - Add 'bits()' method to return the underlying integer, useful when
      passing flag values to C.

 - 'bitfield' module: add conversions from/to 'Bounded' of matching
   width, so that users of nested bitfields don't need ad hoc 'impl's,
   e.g. an 8-bit field can itself be a bitfield backed by a 'u8':

       bitfield! {
           struct Version(u8) {
               7:4 major;
               3:0 minor;
           }
       }

       bitfield! {
           struct Id(u16) {
               15:8 vendor;
               7:0 version => Version;
           }
       }

       let id = Id::from_raw(0x10_42);
       assert_eq!(id.version().major(), 4);
       assert_eq!(id.version().minor(), 2);

   Use this in Tyr to drop two hand-written conversions.

 - 'time' module:

    - Make 'Instant' generic over the time unit and add 'Sec' as a unit,
      so that 'Instant<C, Sec>' reads a clock in seconds.

    - Make 'Delta' division and remainder panic consistently on 32-bit
      and 64-bit when the divisor is zero or the operation overflows,
      document the panic conditions and add '#[track_caller]' so that
      the panic message points at the caller.

    - Add 'hrtimer_forward_safe_from_callback()' to the C hrtimer core
      and use it for 'HrTimerCallbackContext::forward()' to close a race
      with a concurrent start of the timer.

    - Remove 'HrTimer::expires()', which read the expiry without holding
      the base lock and had no users.

    - Add 'HrTimer::active()' to query whether a timer is started or
      running.

    - Add examples and KUnit tests for the 'Delta' conversion methods.

    - Replace leftover "clock source" wording in the documentation with
      "clock".

 - 'xarray' module:

    - Fix false positive lockdep warnings caused by all 'XArray'
      instances sharing a single lock class. 'XArray::new' now takes a
      name and a 'LockClassKey', and the new 'new_xarray!' macro
      supplies a unique class for each call site.

    - Add a 'Debug' implementation for 'StoreError'.

    - Clean up the formatting of 'use' clauses and of a documentation
      example to follow the kernel coding guidelines.

 - 'num' module:

    - Remove the narrowing 'uX_into_uY()' functions, since their
      functionality has been superseded by the 'cv!' macro.

    - Document why 'Integer' is sealed.

 - 'workqueue' module: make the unit of the delay explicit by taking a
   'Delta<Jiffy>' instead of raw 'Jiffies' in 'enqueue_delayed()', e.g.:

       let _ = system_dfl().enqueue_delayed(v, Delta::from_jiffies(12));

 - 'rbtree' module:

    - Fix a future aliasing issue by calling 'rb_erase()' before
      'KBox::from_raw()' in 'remove_current()'.

    - Avoid redundant comparison when looking for the best match.

 - 'cpumask' module: add 'num_possible_cpus()'.

 - 'str' module: add example for 'Formatter::new()'.

 - 'of' module: remove 'unsafe' block by using our 'pin_init::zeroed()'.

 - Prelude: remove obsolete '{align,size}_of{,_val}()' re-exports.

'macros' crate:

 - Add a new '#[const_only]' attribute to restrict a 'const fn' to
   constant evaluation, similar to C++'s 'consteval' keyword. That is,
   failing the build if a call remains in runtime code.

   Use it for the 'IdArray' constructors for device ID tables:

       #[const_only]
       pub const fn new(ids: [(T, &'static U); N]) -> Self {
           // ...
       }

 - Add a new '#[macro_export_scoped]' attribute to export a declarative
   macro from the module where it is defined without making its name
   available at the crate root:

       mod foo {
           #[macro_export_scoped]
           macro_rules! my_macro {
               () => {}
           }
       }

       foo::my_macro!();

   Then clean up the 'build_assert', 'list' and 'io' modules using it.

 - Drop the need for leading underscores on the parameters of
   '#[optional]' methods of the '#[vtable]' macro.

   Use it to clean the ones in the 'miscdevice' module, e.g.:

            /// Read from this miscdevice.
            #[optional]
       -    fn read_iter(_kiocb: ..., _iov: &mut ...) -> Result<usize>;
       +    fn read_iter(kiocb: ..., iov: &mut ...) -> Result<usize>;

'pin-init' crate:

 "Documentation:

   - Document safe self-referential struct creation in '#[pin_data]'.

  Cleanups:

   - Use the visibility of the most visible field for projection methods
     instead of the struct's visibility. This hides the unusable
     'project()' method from public structs when all fields are private.

   - Hide 'HasPinData' implementations from rustdoc (the trait is
     pin-init implementation detail and is already hidden).

   - Handle Rust 1.102's 'clippy::large_unopt_stack_frames' lint.

   - Normalize generic bounds into 'where' clauses in generated code to
     avoid 'clippy::multiple_bound_locations' warnings."

Documentation:

 - Add coding guidelines on when to implement 'Display' and 'Debug'.

'MAINTAINERS':

 - Add the new 'XARRAY [RUST]' entry, maintained by Daniel Gomez and
   Matthew Wilcox, with Andreas Hindborg as reviewer.

 - Add the new 'num-next' tree for 'RUST [NUM]' -- Alexandre Courbot
   will send PRs through 'rust-next'.

 - Add the Rust for Linux mailing list to 'ANDROID DRIVERS' now that
   Rust Binder is the only driver there.

And some other fixes, cleanups and improvements.

----------------------------------------------------------------
Alexandre Courbot (2):
      rust: bitfield: add conversions to Bounded of matching width
      MAINTAINERS: add tree for the Rust num module

Andreas Hindborg (10):
      rust: xarray: fix false positive lockdep warnings
      rust: xarray: minor formatting fixes
      rust: xarray: add debug format for `StoreError`
      rust: hrtimer: add active() method to query timer state
      rust: alloc: add per-task memalloc scope abstractions
      rust: alloc: add a ring buffer implementation
      rust: add a wrapper for the `num_possible_cpus` C function
      rust: impl_flags: add method to return underlying integer
      rust: impl_flags: add conversion functions
      rust: impl_flags: add bitwise operations with the underlying type

Ard Biesheuvel (2):
      kbuild: rust: Pass $(modkern_cflags) when compiling inline-helper bitcode
      rust: Omit visibility pragma when calling bindgen

Benno Lossin (1):
      rust: of: replace `core::mem::zeroed` with `pin_init::zeroed`

Bilal Hashim (1):
      rust: rbtree: call rb_erase() before KBox::from_raw() in remove_current()

Carlos Llamas (1):
      MAINTAINERS: add rust-for-linux list to binder

Daniel Gomez (1):
      rust: rxarray: add rust xarray support

Eliot Courtney (2):
      rust: alloc: add Vec::try_push_init and Vec::push_init
      rust: alloc: add ArrayVec

FUJITA Tomonori (17):
      rust: time: make Instant generic over the time unit
      rust: time: add Instant in seconds
      rust: time: remove leftover "clock source" wording from doc comments
      hrtimer: Add hrtimer_forward_safe_from_callback()
      rust: hrtimer: Use hrtimer_forward_safe_from_callback()
      rust: hrtimer: Remove HrTimer::expires()
      rust: time: add examples to Delta methods
      rust: time: add KUnit tests for Delta boundaries
      rust: time: add #[track_caller] to Delta division and remainder
      rust: math: add div64_u64() and div64_u64_round_up()
      pwm: th1520: Fix 32-bit build with COMPILE_TEST
      rust: workqueue: take a Delta<Jiffy> for the enqueue delay
      docs: rust: add guidelines for Display and Debug
      rust: bug: make warn_flags! take a once flag
      rust: bug: add warn_on_once!
      rust: compiler_builtins: Fix silent trap in prohibited intrinsics
      rust: core_builtins: Implement __aeabi_uldivmod() for arm

Gary Guo (15):
      rust: pin-init: internal: allow `clippy::large_unopt_stack_frames`
      rust: pin-init: internal: use visibility of the most visible field for projection
      rust: pin-init: internal: hide `HasPinData` impl
      rust: macros: drop underscores from `#[optional]` methods
      rust: prelude: remove `size_of` and friends
      rust: pin-init: document self-referential feature
      rust: num: remove narrowing `uX_into_uY` functions
      rust: pin-init: internal: add `new_bound` helper
      rust: pin-init: internal: normalize bounds in generics
      rust: macros: add `#[macro_export_scoped]`
      rust: generalize `build_error` to `const_eval_select`
      rust: build_assert: remove macros from crate root
      rust: const_eval: add `#[const_only]` attribute
      rust: list: convert to use `#[macro_export_scoped]`
      rust: io: convert to use `#[macro_export_scoped]`

Joel Fernandes (1):
      rust: rbtree: remove redundant comparison in find_best_match

Link Mauve (1):
      rust: num: Add inline annotation to Bounded methods

Miguel Ojeda (9):
      rust: init: clean Rust 1.102.0's `clippy::large_unopt_stack_frames` lint
      Merge tag 'alloc-7.5-rc1' of https://github.com/Rust-for-Linux/linux into rust-next
      Merge tag 'rust-timekeeping-for-v7.5-rc1' of https://github.com/Rust-for-Linux/linux into rust-next
      Merge tag 'rust-xarray-for-v7.5-rc1' of https://github.com/Rust-for-Linux/linux into rust-next
      Merge patch series "rust: add `#[macro_export_scoped]` for scoped declarative macro"
      Merge tag 'pin-init-v7.5' of https://github.com/Rust-for-Linux/linux into rust-next
      rust: std_vendor: add `likely()`, `unlikely()` and `cold_path()`
      rust: bug: hint `warn_on!` conditions as unlikely
      Merge tag 'rxarray-v7.5' of git://git.kernel.org/pub/scm/linux/kernel/git/da.gomez/linux into rust-next

Peder Bergan (4):
      rust: str: add an example for Formatter::new
      kbuild: rust: drop the obsolete libclang stack-init probe
      rust: kbuild: generate a symbol version for rust_build_error
      rust: alloc: check the length precondition in Vec::from_raw_parts

Sagar Taunk (1):
      rust: workqueue: fix SAFETY comment incorrectly referencing `Arc`

Stijn Tintel (1):
      rust: bindgen: disable GCC latent entropy plugin

Thomas Weißschuh (1):
      compiler_types: drop the Rust bindgen workaround for BTF_TYPE_TAG()

Younes Akhouayri (1):
      rust: num: document why Integer is sealed

chenhan (2):
      rust: time: rename the rem_nanos() divisor
      rust: time: make Delta division and remainder fail consistently

 Documentation/rust/coding-guidelines.rst |   26 +
 MAINTAINERS                              |   14 +
 drivers/gpu/drm/tyr/regs.rs              |   30 +-
 drivers/gpu/drm/tyr/vm.rs                |   13 -
 drivers/pwm/pwm_th1520.rs                |    8 +-
 include/linux/compiler_types.h           |    6 +-
 include/linux/hidden.h                   |    5 +
 include/linux/hrtimer.h                  |    4 +
 kernel/time/hrtimer.c                    |   30 +
 lib/Kconfig                              |   11 +
 rust/Makefile                            |   97 +-
 rust/bindings/bindings_helper.h          |    1 +
 rust/build_error.rs                      |   31 -
 rust/compiler_builtins.rs                |   98 +--
 rust/const_eval_select.rs                |   44 +
 rust/core_builtins.rs                    |  165 ++++
 rust/exports.c                           |    6 +-
 rust/helpers/cpumask.c                   |    6 +
 rust/helpers/mm.c                        |   10 +
 rust/helpers/time.c                      |   10 +
 rust/helpers/xarray.c                    |   17 +-
 rust/kernel/Kconfig.test                 |   10 +
 rust/kernel/alloc.rs                     |   10 +
 rust/kernel/alloc/arrayvec.rs            |  351 ++++++++
 rust/kernel/alloc/kvec.rs                |  103 ++-
 rust/kernel/alloc/kvec/errors.rs         |   32 +-
 rust/kernel/alloc/ringbuffer.rs          |  453 ++++++++++
 rust/kernel/alloc/scoped.rs              |  134 +++
 rust/kernel/bitfield.rs                  |   82 +-
 rust/kernel/bug.rs                       |  103 ++-
 rust/kernel/build_assert.rs              |   26 +-
 rust/kernel/configfs.rs                  |    4 +-
 rust/kernel/const_eval.rs                |    9 +
 rust/kernel/cpumask.rs                   |   13 +
 rust/kernel/device_id.rs                 |    4 +
 rust/kernel/firmware.rs                  |    4 +-
 rust/kernel/fmt.rs                       |   77 ++
 rust/kernel/impl_flags.rs                |  105 ++-
 rust/kernel/init.rs                      |    8 +-
 rust/kernel/io.rs                        |   31 +-
 rust/kernel/lib.rs                       |    5 +-
 rust/kernel/list/arc.rs                  |    4 +-
 rust/kernel/list/arc_field.rs            |    4 +-
 rust/kernel/list/impl_list_item_mod.rs   |   14 +-
 rust/kernel/math.rs                      |   73 ++
 rust/kernel/miscdevice.rs                |   32 +-
 rust/kernel/num.rs                       |    1 +
 rust/kernel/num/bounded.rs               |   11 +
 rust/kernel/num/casts.rs                 |   58 +-
 rust/kernel/of.rs                        |    4 +-
 rust/kernel/pci/cap.rs                   |    6 +-
 rust/kernel/prelude.rs                   |   13 +-
 rust/kernel/ptr.rs                       |    8 +-
 rust/kernel/rbtree.rs                    |   19 +-
 rust/kernel/rxarray.rs                   | 1407 ++++++++++++++++++++++++++++++
 rust/kernel/std_vendor.rs                |  136 +++
 rust/kernel/str.rs                       |   16 +
 rust/kernel/sync/atomic.rs               |    2 +-
 rust/kernel/time.rs                      |  337 +++++--
 rust/kernel/time/hrtimer.rs              |  108 ++-
 rust/kernel/workqueue.rs                 |   18 +-
 rust/kernel/xarray.rs                    |   66 +-
 rust/macros/const_eval.rs                |   24 +
 rust/macros/helpers.rs                   |   16 +
 rust/macros/lib.rs                       |   51 ++
 rust/macros/macro_export_scoped.rs       |   56 ++
 rust/macros/vtable.rs                    |    2 +
 rust/pin-init/internal/src/init.rs       |    2 +-
 rust/pin-init/internal/src/pin_data.rs   |  201 +++--
 rust/pin-init/internal/src/util.rs       |  120 ++-
 rust/pin-init/src/lib.rs                 |  189 +++-
 scripts/Kconfig.toolchain                |    6 +
 scripts/Makefile.build                   |    2 +-
 scripts/generate_rust_analyzer.py        |   16 +-
 74 files changed, 4608 insertions(+), 610 deletions(-)
 delete mode 100644 rust/build_error.rs
 create mode 100644 rust/const_eval_select.rs
 create mode 100644 rust/core_builtins.rs
 create mode 100644 rust/kernel/alloc/arrayvec.rs
 create mode 100644 rust/kernel/alloc/ringbuffer.rs
 create mode 100644 rust/kernel/alloc/scoped.rs
 create mode 100644 rust/kernel/const_eval.rs
 create mode 100644 rust/kernel/math.rs
 create mode 100644 rust/kernel/rxarray.rs
 create mode 100644 rust/macros/const_eval.rs
 create mode 100644 rust/macros/macro_export_scoped.rs
