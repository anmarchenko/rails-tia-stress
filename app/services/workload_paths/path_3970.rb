# frozen_string_literal: true

module WorkloadPaths
  class Path3970
    INDEX = 3970
    MODEL_OFFSETS = [106, 150, 14, 169, 32, 25].freeze
    SALT = 54972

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
