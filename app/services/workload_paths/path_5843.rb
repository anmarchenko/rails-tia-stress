# frozen_string_literal: true

module WorkloadPaths
  class Path5843
    INDEX = 5843
    MODEL_OFFSETS = [75, 51, 38, 131, 99, 180, 42].freeze
    SALT = 29348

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
