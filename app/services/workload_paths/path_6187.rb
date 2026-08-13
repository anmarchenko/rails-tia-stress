# frozen_string_literal: true

module WorkloadPaths
  class Path6187
    INDEX = 6187
    MODEL_OFFSETS = [61, 186, 116, 131, 133, 68, 170, 2].freeze
    SALT = 64495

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
