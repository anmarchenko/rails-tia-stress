# frozen_string_literal: true

module WorkloadPaths
  class Path0943
    INDEX = 943
    MODEL_OFFSETS = [5, 197, 175, 59, 139, 174, 75, 142].freeze
    SALT = 65929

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
