# frozen_string_literal: true

module WorkloadPaths
  class Path6048
    INDEX = 6048
    MODEL_OFFSETS = [181, 47, 1, 120, 50, 171, 111, 131, 147, 34, 187, 107].freeze
    SALT = 53939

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
