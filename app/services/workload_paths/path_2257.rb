# frozen_string_literal: true

module WorkloadPaths
  class Path2257
    INDEX = 2257
    MODEL_OFFSETS = [56, 189, 198, 115, 107].freeze
    SALT = 86914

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
