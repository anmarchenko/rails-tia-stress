# frozen_string_literal: true

module WorkloadPaths
  class Path6256
    INDEX = 6256
    MODEL_OFFSETS = [6, 55, 175, 37, 128, 131, 53, 32, 3, 100, 142].freeze
    SALT = 98853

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
