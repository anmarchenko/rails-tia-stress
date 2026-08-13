# frozen_string_literal: true

module WorkloadPaths
  class Path4804
    INDEX = 4804
    MODEL_OFFSETS = [3, 71, 113, 144, 130, 139].freeze
    SALT = 88032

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
