# frozen_string_literal: true

module WorkloadPaths
  class Path6450
    INDEX = 6450
    MODEL_OFFSETS = [49, 159, 44, 196, 0, 119, 8, 161, 189, 191, 177, 101].freeze
    SALT = 17817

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
