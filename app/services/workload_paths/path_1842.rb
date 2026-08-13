# frozen_string_literal: true

module WorkloadPaths
  class Path1842
    INDEX = 1842
    MODEL_OFFSETS = [175, 198, 146, 79, 197, 32, 41, 192, 159].freeze
    SALT = 25305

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
