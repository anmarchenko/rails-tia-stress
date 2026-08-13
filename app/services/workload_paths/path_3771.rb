# frozen_string_literal: true

module WorkloadPaths
  class Path3771
    INDEX = 3771
    MODEL_OFFSETS = [164, 46, 103, 77, 136, 180, 170, 32, 133, 66].freeze
    SALT = 83348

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
