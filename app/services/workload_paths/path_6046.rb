# frozen_string_literal: true

module WorkloadPaths
  class Path6046
    INDEX = 6046
    MODEL_OFFSETS = [37, 13, 176, 2, 34, 15, 45, 188, 131, 173, 43, 126].freeze
    SALT = 79831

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
