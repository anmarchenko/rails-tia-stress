# frozen_string_literal: true

module WorkloadPaths
  class Path4014
    INDEX = 4014
    MODEL_OFFSETS = [35, 13, 122, 116, 2, 168, 131, 177, 167, 142, 23].freeze
    SALT = 33807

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
