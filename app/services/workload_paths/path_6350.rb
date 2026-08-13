# frozen_string_literal: true

module WorkloadPaths
  class Path6350
    INDEX = 6350
    MODEL_OFFSETS = [160, 138, 149, 65, 112, 183, 60, 163, 174, 107, 126].freeze
    SALT = 60206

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
