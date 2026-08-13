# frozen_string_literal: true

module WorkloadPaths
  class Path6222
    INDEX = 6222
    MODEL_OFFSETS = [129, 101, 41, 141, 111, 33, 192, 21].freeze
    SALT = 15898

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
