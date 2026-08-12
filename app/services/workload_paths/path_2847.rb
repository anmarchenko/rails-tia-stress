# frozen_string_literal: true

module WorkloadPaths
  class Path2847
    INDEX = 2847
    MODEL_OFFSETS = [154, 132, 7, 11, 92, 60, 81, 197, 46, 16, 119].freeze
    SALT = 90623
    SHIFT = 9
    WINDOW = 4
    CHUNK = 2
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      tokens = tokens.each_slice(WINDOW).map { |slice| slice.join("|") }
      tokens = tokens.map { |token| token.scan(/.{1,#{CHUNK}}/).join("-") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-2847-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
