# frozen_string_literal: true

module WorkloadPaths
  class Path4237
    INDEX = 4237
    MODEL_OFFSETS = [66, 36, 78, 83, 153, 109].freeze
    SALT = 97653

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
