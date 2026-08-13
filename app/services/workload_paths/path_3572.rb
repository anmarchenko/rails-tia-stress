# frozen_string_literal: true

module WorkloadPaths
  class Path3572
    INDEX = 3572
    MODEL_OFFSETS = [195, 86, 47, 192, 171, 55, 113, 53, 66, 58].freeze
    SALT = 58061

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
