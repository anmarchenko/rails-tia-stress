# frozen_string_literal: true

module WorkloadPaths
  class Path6006
    INDEX = 6006
    MODEL_OFFSETS = [68, 131, 170, 196, 5, 126, 80, 75, 26, 153, 195, 137].freeze
    SALT = 73516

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
