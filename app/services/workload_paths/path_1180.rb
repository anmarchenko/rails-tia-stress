# frozen_string_literal: true

module WorkloadPaths
  class Path1180
    INDEX = 1180
    MODEL_OFFSETS = [172, 62, 110, 179, 130, 135, 166, 188, 168, 194].freeze
    SALT = 37465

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
