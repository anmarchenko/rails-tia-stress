# frozen_string_literal: true

module WorkloadPaths
  class Path0659
    INDEX = 659
    MODEL_OFFSETS = [115, 183, 120, 181, 58, 106, 108].freeze
    SALT = 89336
    SHIFT = 8
    WINDOW = 5
    CHUNK = 6
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.each_slice(WINDOW).map { |slice| slice.join("|") }
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      tokens = tokens.reverse_each.with_index.map { |token, index| "#{token}:#{(seed + index + SALT) % 97}" }
      tokens = tokens.sort_by { |token| [(token.bytes.sum + SALT) % 31, token.length] }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-0659-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
