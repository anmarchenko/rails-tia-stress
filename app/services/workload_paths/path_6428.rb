# frozen_string_literal: true

module WorkloadPaths
  class Path6428
    INDEX = 6428
    MODEL_OFFSETS = [29, 194, 77, 105, 130, 48, 106, 82, 167, 27, 107].freeze
    SALT = 12938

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
