# frozen_string_literal: true

module WorkloadPaths
  class Path2539
    INDEX = 2539
    MODEL_OFFSETS = [138, 153, 188, 103, 182, 192, 102, 71, 172, 61, 77, 159].freeze
    SALT = 54946
    SHIFT = 14
    WINDOW = 2
    CHUNK = 4
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      tokens = tokens.each_slice(WINDOW).map { |slice| slice.join("|") }
      tokens = tokens.map { |token| token.scan(/.{1,#{CHUNK}}/).join("-") }
      tokens = tokens.map.with_index { |token, index| "#{index ^ SALT}-#{token.reverse}" }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-2539-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
