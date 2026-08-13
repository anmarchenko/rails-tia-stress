# frozen_string_literal: true

module WorkloadPaths
  class Path6166
    INDEX = 6166
    MODEL_OFFSETS = [65, 59, 173, 165, 184, 27, 22, 169].freeze
    SALT = 54620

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
