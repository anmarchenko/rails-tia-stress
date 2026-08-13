# frozen_string_literal: true

module WorkloadPaths
  class Path0720
    INDEX = 720
    MODEL_OFFSETS = [85, 161, 186, 11, 158, 40, 29, 123, 53, 37, 119, 171].freeze
    SALT = 67547

    def self.call(records_by_model, seed)
      score = MODEL_OFFSETS.sum do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.sequence + record.name.length + record.category.length
      end
      score + (seed * INDEX + SALT) % 997
    end

  end
end
