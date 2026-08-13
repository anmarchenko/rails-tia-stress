# frozen_string_literal: true

module WorkloadPaths
  class Path5288
    INDEX = 5288
    MODEL_OFFSETS = [78, 197, 145, 178, 80, 149, 152, 24, 135, 87].freeze
    SALT = 23244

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
