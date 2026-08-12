# frozen_string_literal: true

module WorkloadPaths
  class Path2483
    INDEX = 2483
    MODEL_OFFSETS = [116, 107, 46, 169, 135, 128, 6, 192, 111, 14, 97, 82].freeze
    SALT = 74476
    SHIFT = 19
    WINDOW = 2
    CHUNK = 6
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.sort_by { |token| [(token.bytes.sum + SALT) % 31, token.length] }
      tokens = tokens.each_slice(WINDOW).map { |slice| slice.join("|") }
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-2483-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
