# frozen_string_literal: true

module WorkloadPaths
  class Path6190
    INDEX = 6190
    MODEL_OFFSETS = [160, 109, 73, 70, 189, 126].freeze
    SALT = 22009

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
