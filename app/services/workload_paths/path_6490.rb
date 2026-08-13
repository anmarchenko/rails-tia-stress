# frozen_string_literal: true

module WorkloadPaths
  class Path6490
    INDEX = 6490
    MODEL_OFFSETS = [74, 105, 150, 184, 39, 132, 89, 91].freeze
    SALT = 96873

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
