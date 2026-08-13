# frozen_string_literal: true

module WorkloadPaths
  class Path2019
    INDEX = 2019
    MODEL_OFFSETS = [22, 18, 166, 192, 118, 138, 188, 146, 176, 46, 83].freeze
    SALT = 10727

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
