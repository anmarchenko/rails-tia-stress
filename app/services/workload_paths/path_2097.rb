# frozen_string_literal: true

module WorkloadPaths
  class Path2097
    INDEX = 2097
    MODEL_OFFSETS = [115, 180, 6, 96, 35, 152].freeze
    SALT = 52144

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
