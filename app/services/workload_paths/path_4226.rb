# frozen_string_literal: true

module WorkloadPaths
  class Path4226
    INDEX = 4226
    MODEL_OFFSETS = [152, 131, 116, 6, 167, 11, 78, 25, 45, 0].freeze
    SALT = 54442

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
