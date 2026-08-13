# frozen_string_literal: true

module WorkloadPaths
  class Path5395
    INDEX = 5395
    MODEL_OFFSETS = [72, 110, 148, 46, 125, 150, 57, 195, 194].freeze
    SALT = 73442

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
