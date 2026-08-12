# frozen_string_literal: true

module WorkloadPaths
  class Path2494
    INDEX = 2494
    MODEL_OFFSETS = [114, 37, 32, 119, 82, 123, 104, 78, 132, 93, 69, 178].freeze
    SALT = 35253
    SHIFT = 18
    WINDOW = 3
    CHUNK = 4
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.reverse_each.with_index.map { |token, index| "#{token}:#{(seed + index + SALT) % 97}" }
      tokens = tokens.map { |token| token.scan(/.{1,#{CHUNK}}/).join("-") }
      tokens = tokens.each_slice(WINDOW).map { |slice| slice.join("|") }
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-2494-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
