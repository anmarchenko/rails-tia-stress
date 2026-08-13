# frozen_string_literal: true

module WorkloadPaths
  class Path4373
    INDEX = 4373
    MODEL_OFFSETS = [86, 102, 127, 65, 172, 122, 28, 91].freeze
    SALT = 16318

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
