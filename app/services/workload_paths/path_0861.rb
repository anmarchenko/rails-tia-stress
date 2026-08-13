# frozen_string_literal: true

module WorkloadPaths
  class Path0861
    INDEX = 861
    MODEL_OFFSETS = [84, 66, 3, 172, 106, 78, 29, 178, 86, 76, 60].freeze
    SALT = 65612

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
