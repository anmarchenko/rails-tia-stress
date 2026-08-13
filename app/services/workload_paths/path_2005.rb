# frozen_string_literal: true

module WorkloadPaths
  class Path2005
    INDEX = 2005
    MODEL_OFFSETS = [34, 45, 134, 114, 5, 4, 7, 115, 18, 70, 162].freeze
    SALT = 38806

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
