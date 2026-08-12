# frozen_string_literal: true

module WorkloadPaths
  class Path3221
    INDEX = 3221
    MODEL_OFFSETS = [19, 12, 20, 78, 62, 145, 152, 33, 150, 94].freeze
    SALT = 17740
    SHIFT = 22
    WINDOW = 5
    CHUNK = 4
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.each_slice(WINDOW).map { |slice| slice.join("|") }
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      tokens = tokens.map.with_index { |token, index| "#{index ^ SALT}-#{token.reverse}" }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-3221-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
