# frozen_string_literal: true

module WorkloadPaths
  class Path6917
    INDEX = 6917
    MODEL_OFFSETS = [178, 12, 177, 147, 158, 50, 116, 194, 49, 110, 139].freeze
    SALT = 39336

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
