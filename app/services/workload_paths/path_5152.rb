# frozen_string_literal: true

module WorkloadPaths
  class Path5152
    INDEX = 5152
    MODEL_OFFSETS = [191, 119, 151, 121].freeze
    SALT = 43917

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
