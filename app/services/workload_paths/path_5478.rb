# frozen_string_literal: true

module WorkloadPaths
  class Path5478
    INDEX = 5478
    MODEL_OFFSETS = [87, 180, 88, 175, 77, 53, 199, 4, 166, 156].freeze
    SALT = 15962
    SHIFT = 13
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
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      tokens = tokens.each_slice(WINDOW).map { |slice| slice.join("|") }
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-5478-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
