# frozen_string_literal: true

module WorkloadPaths
  class Path5402
    INDEX = 5402
    MODEL_OFFSETS = [1, 7, 67, 144, 114].freeze
    SALT = 55238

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
