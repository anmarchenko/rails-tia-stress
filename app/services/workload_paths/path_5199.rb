# frozen_string_literal: true

module WorkloadPaths
  class Path5199
    INDEX = 5199
    MODEL_OFFSETS = [139, 7, 17, 198, 30, 73, 187, 22, 117, 0].freeze
    SALT = 23852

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
