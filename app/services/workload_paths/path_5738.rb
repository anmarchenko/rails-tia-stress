# frozen_string_literal: true

module WorkloadPaths
  class Path5738
    INDEX = 5738
    MODEL_OFFSETS = [137, 177, 52, 110, 198, 95, 86, 189].freeze
    SALT = 50776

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
