# frozen_string_literal: true

module WorkloadPaths
  class Path6033
    INDEX = 6033
    MODEL_OFFSETS = [195, 32, 26, 91, 90, 45, 196, 34, 116, 83, 124].freeze
    SALT = 65554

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
