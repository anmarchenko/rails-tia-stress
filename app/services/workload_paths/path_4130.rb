# frozen_string_literal: true

module WorkloadPaths
  class Path4130
    INDEX = 4130
    MODEL_OFFSETS = [11, 17, 116, 129, 151, 16, 41].freeze
    SALT = 93182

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
