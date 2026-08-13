# frozen_string_literal: true

module WorkloadPaths
  class Path4744
    INDEX = 4744
    MODEL_OFFSETS = [4, 119, 195, 91, 123, 143, 105].freeze
    SALT = 21059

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
