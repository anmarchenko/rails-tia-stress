# frozen_string_literal: true

module WorkloadPaths
  class Path1821
    INDEX = 1821
    MODEL_OFFSETS = [98, 107, 22, 181, 20, 113, 134, 58, 83].freeze
    SALT = 49705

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
