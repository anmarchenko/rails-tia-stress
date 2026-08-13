# frozen_string_literal: true

module WorkloadPaths
  class Path0155
    INDEX = 155
    MODEL_OFFSETS = [60, 93, 26, 12, 158, 40, 180, 154, 37, 14].freeze
    SALT = 31611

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
